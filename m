From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/newt: add documentation chapter
Date: Sat, 26 Jul 2025 12:34:20 +0000
Message-ID: <428592.patch.cd287989d11d@nixpkgs.nixlore.dev>
In-Reply-To: <428592@nixpkgs.nixlore.dev>
References: <428592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428592/commits/cd287989d11d3eccf6829edc33cba605ed4e9798
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/doc/manual/redirects.json            |  3 ++
 nixos/modules/services/networking/newt.md  | 38 ++++++++++++++++++++++
 nixos/modules/services/networking/newt.nix |  8 ++++-
 3 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/networking/newt.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index e7a60706ecfe..9559560920fb 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1588,6 +1588,9 @@
   "module-services-web-apps-pihole-web-configuration": [
     "index.html#module-services-web-apps-pihole-web-configuration"
   ],
+  "module-services-newt": [
+    "index.html#module-services-newt"
+  ],
   "ch-profiles": [
     "index.html#ch-profiles"
   ],
diff --git a/nixos/modules/services/networking/newt.md b/nixos/modules/services/networking/newt.md
new file mode 100644
index 000000000000..4a3ae846f73c
--- /dev/null
+++ b/nixos/modules/services/networking/newt.md
@@ -0,0 +1,38 @@
+# Newt {#module-services-newt}
+
+Newt is a tunneling client for [Pangolin](https://pangolin.net/). It is designed to securely expose private resources as orchestrated by a Pangolin server. It is the client component of the [Pangolin stack](https://docs.pangolin.net/).
+
+It does not use stateful configuration files; the module simply wraps Newt inside a sandboxed systemd service and uses the Newt command-line flags or environment variables to configure a connection to a Pangolin instance. Thus, this module acts as a more robust alternative to the `nix-shell` commands suggested in the Pangolin dashboard.
+
+To set it up, create a file owned by `root` with permissions `700` to store the {env}`NEWT_SECRET` environment variable. This file may contain other environment variables, like {env}`NEWT_ID` or {env}`PANGOLIN_ENDPOINT`. This removes the need for setting the Newt ID and endpoint in your NixOS configuration via the {option}`services.newt.settings` option, and keeps them out of the Nix Store. Below is an example of the environment file's syntax:
+
+```bash
+NEWT_SECRET=nnisrfsdfc7prqsp9ewo1dvtvci50j5uiqotez00dgap0ii2
+NEWT_ID=2ix2t8xk22ubpfy
+PANGOLIN_ENDPOINT=https://pangolin.example.test
+```
+
+Those credentials can be found during site generation in the Pangolin dashboard. Once a site is created, these credentials are not shown again. After setting up the environment file, the following can be added to the NixOS configuration:
+
+```nix
+{
+  services.newt = {
+    enable = true;
+    environmentFile = "/var/lib/secrets/newt.env"
+    settings = {
+      log-level = "DEBUG";
+      mtu = 1280;
+      ping-timeout = "10s";
+      # You can also set up the ID, endpoint and secret via the `settings`
+      # option, but this will cause them to be leaked in the Nix Store:
+      # id = "2ix2t8xk22ubpfy";
+      # endpoint = "https://pangolin.example.test";
+      # secret = "nnisrfsdfc7prqsp9ewo1dvtvci50j5uiqotez00dgap0ii2";
+    };
+  };
+}
+```
+
+After rebuilding, the `newt.service` systemd unit should be running and connected to the specified Pangolin instance.
+
+See the [upstream documentation](https://docs.pangolin.net/manage/sites/configure-site) for more information on Newt.
diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
index 3241554d2bf7..f834156f88b6 100644
--- a/nixos/modules/services/networking/newt.nix
+++ b/nixos/modules/services/networking/newt.nix
@@ -164,5 +164,11 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ jackr ];
+  meta = {
+    doc = ./newt.md;
+    maintainers = with lib.maintainers; [
+      jackr
+      sigmasquadron
+    ];
+  };
 }
