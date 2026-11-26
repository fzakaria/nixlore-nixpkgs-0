From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/versitygw: document separate admin listener
Date: Thu, 26 Nov 2026 21:54:00 +0000
Message-ID: <593874.patch.20bebe8315c8@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/20bebe8315c81e60eb0a7ba86a2e4fad576411a3
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-sol)
---
 nixos/modules/services/web-servers/versitygw.md | 17 ++++++++++++++++-
 nixos/tests/versitygw.nix                       |  9 +++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/versitygw.md b/nixos/modules/services/web-servers/versitygw.md
index 3d038946f048..8508877be701 100644
--- a/nixos/modules/services/web-servers/versitygw.md
+++ b/nixos/modules/services/web-servers/versitygw.md
@@ -9,7 +9,10 @@ through an S3-compatible API. It requires a filesystem with extended attributes.
     enable = true;
     rootDirectory = "/srv/versitygw";
     environmentFile = "/run/secrets/versitygw.env";
-    settings.VGW_PORT = "127.0.0.1:7070";
+    settings = {
+      VGW_PORT = "127.0.0.1:7070";
+      VGW_ADMIN_PORT = "127.0.0.1:7080";
+    };
   };
 }
 ```
@@ -47,6 +50,18 @@ the rendered file: the service receives these credentials at runtime.
 The service does not open firewall ports. Without an explicit `VGW_PORT`,
 VersityGW listens on all interfaces on port 7070. Set an appropriate bind
 address and configure TLS or a reverse proxy before exposing the gateway.
+Without `VGW_ADMIN_PORT`, the admin API shares the S3 listener. The example
+separates it onto loopback port 7080; forward only the S3 listener through a
+public reverse proxy and keep the admin endpoint restricted. Configure the
+administration CLI to use `http://127.0.0.1:7080` on the gateway host.
+
+A separate admin listener does not inherit the S3 TLS certificate and key.
+Unless both `VGW_ADMIN_CERT` and `VGW_ADMIN_CERT_KEY` are set, it serves plaintext
+HTTP, even when S3 uses TLS. If exposing it beyond loopback, configure its own
+TLS certificate pair or a restricted TLS-terminating proxy. The certificate and
+key files must be readable by the service user; keep private keys out of the
+Nix store.
+
 Additional upstream flags can be configured through their environment variables
 in [](#opt-services.versitygw.settings).
 
diff --git a/nixos/tests/versitygw.nix b/nixos/tests/versitygw.nix
index 6098ca7dbdb0..5db511698ece 100644
--- a/nixos/tests/versitygw.nix
+++ b/nixos/tests/versitygw.nix
@@ -18,6 +18,7 @@ let
       };
     }
   );
+  admin = "${pkgs.versitygw}/bin/versitygw admin --access fixture-root --secret fixture-root-secret";
   checkS3 =
     pkgs.writers.writePython3 "versitygw-check-s3"
       {
@@ -100,6 +101,7 @@ in
       usersFile = "/run/versitygw-test/users.json";
       settings = {
         VGW_PORT = "127.0.0.1:7070";
+        VGW_ADMIN_PORT = "127.0.0.1:7080";
         VGW_QUIET = true;
         VGW_MAX_REQUESTS = 100;
         VGW_UNUSED = null;
@@ -144,6 +146,13 @@ in
     machine.wait_for_unit("versitygw.service")
     machine.wait_for_open_port(7070)
 
+    with subtest("admin API is confined to its separate loopback listener"):
+        machine.fail("${admin} --endpoint-url http://127.0.0.1:7070 list-users")
+        machine.wait_for_open_port(7080, timeout=60)
+        assert "fixture-reader" in machine.succeed("${admin} --endpoint-url http://127.0.0.1:7080 list-users")
+        listeners = machine.succeed("ss -ltnH 'sport = :7080'").splitlines()
+        assert [line.split()[3] for line in listeners] == ["127.0.0.1:7080"]
+
     with subtest("external sidecar metadata and version storage"):
         unseeded.succeed("${checkS3} external-storage")
         unseeded.succeed("test -n \"$(find /srv/s3-metadata -type f -print -quit)\"")
