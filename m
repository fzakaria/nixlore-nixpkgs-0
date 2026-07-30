From: "Lio Lunesu" <lio.lunesu@defang.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.ec2-image: cover IMDS rejecting the token it issued
Date: Thu, 30 Jul 2026 09:37:51 +0000
Message-ID: <547362.patch.62d885c2611a@nixpkgs.nixlore.dev>
In-Reply-To: <547362@nixpkgs.nixlore.dev>
References: <547362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547362/commits/62d885c2611a0db71d9c778779c3e4c3b1a666cf
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regression this guards against is a fetch-ec2-metadata run where
token acquisition succeeds and every authenticated request then 401s:
the script used to fetch nothing, write nothing and exit 0, leaving
amazon-init to conclude the instance simply had no user data.

The shared IMDSv2 mock learns an optional latest/api/token-issued file.
When present it is handed out on PUT /latest/api/token while validation
still compares against latest/api/token, which reproduces that state
exactly. The subtest asserts the unit fails, that /etc/ec2-metadata/
user-data is not created, and that the unit recovers once the metadata
service behaves again. It pins Restart=no for its duration so the
auto-restart does not race the assertions.

Assisted-by: Claude Code (claude-opus-5)
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01Sxoeoon2SQcbxnaG9tExNY
---
 nixos/tests/common/imds-server.py | 19 ++++++++++++--
 nixos/tests/ec2-image.nix         | 41 +++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/common/imds-server.py b/nixos/tests/common/imds-server.py
index b190434f4535..920e366fdf29 100644
--- a/nixos/tests/common/imds-server.py
+++ b/nixos/tests/common/imds-server.py
@@ -7,7 +7,11 @@ guestfwd and socat contexts.
 Usage: imds-server <metadata-directory>
 
 The metadata directory should contain:
-  latest/api/token                        - Token value (returned on PUT)
+  latest/api/token                        - Token value accepted on GET
+  latest/api/token-issued                 - Optional. Token handed out on PUT
+                                            when it differs from the accepted
+                                            one, to simulate an IMDS that
+                                            rejects the token it just issued.
   1.0/meta-data/hostname                  - Instance hostname
   1.0/meta-data/ami-manifest-path         - AMI manifest path
   1.0/meta-data/instance-id               - Instance ID
@@ -70,13 +74,24 @@ def main():
     else:
         expected_token = None
 
+    # An optional second token to hand out on PUT. When it is present and
+    # differs from the accepted one, every authenticated GET 401s even though
+    # token acquisition looked healthy -- the failure mode that used to leave
+    # the fetcher reporting success with no metadata written.
+    issued_path = os.path.join(base_dir, "latest", "api", "token-issued")
+    if os.path.isfile(issued_path):
+        with open(issued_path) as f:
+            issued_token = f.read().strip()
+    else:
+        issued_token = expected_token
+
     method, path, headers = read_request()
     rel_path = path.lstrip("/")
 
     # PUT /latest/api/token — IMDSv2 token acquisition
     if method == "PUT" and rel_path == "latest/api/token":
         if expected_token is not None:
-            respond("200 OK", expected_token)
+            respond("200 OK", issued_token)
         else:
             respond("404 Not Found", "IMDSv2 token endpoint not configured\n")
         return
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index b711ceadc2d5..2f02c9232b49 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -328,6 +328,47 @@ in
               )
               test_userdata_decompression(machine, user_data_path, proc.stdout, "lzip")
 
+          with subtest("IMDS rejecting the token it issued fails the unit"):
+              # Hand out a token the metadata service will not accept: token
+              # acquisition keeps looking healthy while every authenticated
+              # request 401s.
+              issued_token_path = os.path.join(metadata_dir, "latest", "api", "token-issued")
+              with open(issued_token_path, "w") as f:
+                  f.write("rejected-token-99999")
+
+              # Pin the unit for the duration of the subtest; the auto-restart
+              # added for transient IMDS failures would otherwise race the
+              # assertions below.
+              machine.succeed(
+                  "mkdir -p /run/systemd/system/fetch-ec2-metadata.service.d",
+                  "printf '[Service]\\nRestart=no\\n'"
+                  " > /run/systemd/system/fetch-ec2-metadata.service.d/99-no-restart.conf",
+                  "systemctl daemon-reload",
+              )
+
+              machine.succeed("rm -f /etc/ec2-metadata/user-data")
+              machine.succeed("systemctl reset-failed fetch-ec2-metadata")
+              machine.fail("systemctl restart fetch-ec2-metadata")
+              machine.succeed("systemctl is-failed --quiet fetch-ec2-metadata")
+
+              # The point of the exercise: no user-data means amazon-init must
+              # not be told the instance simply has none.
+              machine.fail("test -e /etc/ec2-metadata/user-data")
+
+              journal = machine.succeed("journalctl -u fetch-ec2-metadata --no-pager -b")
+              assert "failed to access the EC2 instance metadata service" in journal, \
+                  f"Expected the fetcher to report giving up, got: {journal}"
+
+              # Restore a working IMDS and confirm the unit recovers.
+              os.remove(issued_token_path)
+              machine.succeed(
+                  "rm -f /run/systemd/system/fetch-ec2-metadata.service.d/99-no-restart.conf",
+                  "systemctl daemon-reload",
+                  "systemctl reset-failed fetch-ec2-metadata",
+                  "systemctl restart fetch-ec2-metadata",
+                  "test -e /etc/ec2-metadata/user-data",
+              )
+
           with subtest("IPv6 IMDS fallback"):
               # Save hostname fetched via IPv4 for later comparison
               original_hostname = machine.succeed("cat /etc/ec2-metadata/hostname").strip()
