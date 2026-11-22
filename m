From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chhoto-url: 7.5.5 -> 7.11.7
Date: Sun, 22 Nov 2026 11:49:14 +0000
Message-ID: <591716.patch.769b28bcae44@nixpkgs.nixlore.dev>
In-Reply-To: <591716@nixpkgs.nixlore.dev>
References: <591716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591716/commits/769b28bcae440b4e112ede7d933cb4b398c8160b
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SinTan1729/chhoto-url/releases

Since 7.10, chhoto-url starts a health check server on 127.0.0.1:1729,
configurable via CHHOTO_HEALTH_PORT. The module's SocketBindDeny = any
blocks that port, and the service then hangs without opening its main
port. Add settings.CHHOTO_HEALTH_PORT, defaulting to 0 (disabled), and
allow binding it via SocketBindAllow when it is enabled. The NixOS test
now covers both the default and an enabled health endpoint.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../modules/services/web-apps/chhoto-url.nix  | 18 +++++++++-
 nixos/tests/chhoto-url.nix                    | 35 +++++++++++++------
 pkgs/by-name/ch/chhoto-url/package.nix        | 13 ++++---
 3 files changed, 48 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/chhoto-url.nix b/nixos/modules/services/web-apps/chhoto-url.nix
index 54cb6bd81e00..31af0f3f96f1 100644
--- a/nixos/modules/services/web-apps/chhoto-url.nix
+++ b/nixos/modules/services/web-apps/chhoto-url.nix
@@ -141,6 +141,17 @@ in
             description = "The path of a directory which contains a custom landing page.";
             default = null;
           };
+
+          CHHOTO_HEALTH_PORT = lib.mkOption {
+            type = lib.types.port;
+            description = ''
+              The port of the health check endpoint (`/healthz`), which always listens on 127.0.0.1.
+              The endpoint is mainly intended for container health checks.
+              Set to `0` to disable it.
+            '';
+            default = 0;
+            example = 1729;
+          };
         };
       };
     };
@@ -197,7 +208,12 @@ in
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
-        SocketBindAllow = "tcp:${toString cfg.settings.port}";
+        SocketBindAllow = [
+          "tcp:${toString cfg.settings.port}"
+        ]
+        ++ lib.optionals (cfg.settings.CHHOTO_HEALTH_PORT != 0) [
+          "tcp:${toString cfg.settings.CHHOTO_HEALTH_PORT}"
+        ];
         SocketBindDeny = "any";
         SystemCallArchitectures = "native";
         SystemCallFilter = [
diff --git a/nixos/tests/chhoto-url.nix b/nixos/tests/chhoto-url.nix
index 883b71117906..5a54b44d444a 100644
--- a/nixos/tests/chhoto-url.nix
+++ b/nixos/tests/chhoto-url.nix
@@ -4,19 +4,24 @@
   name = "chhoto-url";
   meta.maintainers = with lib.maintainers; [ defelo ];
 
+  defaults.services.chhoto-url = {
+    enable = true;
+    settings.port = 8000;
+    environmentFiles = [
+      (builtins.toFile "chhoto-url.env" ''
+        api_key=api_key
+        password=password
+      '')
+    ];
+  };
+
   nodes.machine = {
-    services.chhoto-url = {
-      enable = true;
-      settings.port = 8000;
-      environmentFiles = [
-        (builtins.toFile "chhoto-url.env" ''
-          api_key=api_key
-          password=password
-        '')
-      ];
-    };
+    services.chhoto-url.settings.CHHOTO_HEALTH_PORT = 1729;
   };
 
+  # The health check endpoint is disabled by default.
+  nodes.nohealth = { };
+
   interactive.nodes.machine = {
     networking.firewall.allowedTCPPorts = [ 8000 ];
     virtualisation.forwardPorts = [
@@ -36,8 +41,18 @@
     import re
     import time
 
+    start_all()
+
+    nohealth.wait_for_unit("chhoto-url.service")
+    nohealth.wait_for_open_port(8000)
+    nohealth.succeed("curl --fail localhost:8000/")
+    nohealth.fail("curl localhost:1729/healthz")
+
     machine.wait_for_unit("chhoto-url.service")
     machine.wait_for_open_port(8000)
+    machine.wait_for_open_port(1729)
+
+    machine.succeed("curl --fail localhost:1729/healthz")
 
     resp = json.loads(machine.succeed("curl localhost:8000/api/getconfig"))
     assert resp["success"] is False
diff --git a/pkgs/by-name/ch/chhoto-url/package.nix b/pkgs/by-name/ch/chhoto-url/package.nix
index 19c410a95b97..a6a6c51a3e8e 100644
--- a/pkgs/by-name/ch/chhoto-url/package.nix
+++ b/pkgs/by-name/ch/chhoto-url/package.nix
@@ -11,26 +11,25 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chhoto-url";
-  version = "7.5.5";
+  version = "7.11.7";
 
   src = fetchFromGitHub {
     owner = "SinTan1729";
     repo = "chhoto-url";
     tag = finalAttrs.version;
-    hash = "sha256-u0S5HHTyuCYKnNDVs8mSjMyOPdhfKwNSIVh4pPXnpPM=";
+    hash = "sha256-ZJLPZvelQZ47PuWF5a6AjmhTgwl9Z/xINJKSQBXi0Fs=";
     fetchLFS = true;
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
   postPatch = ''
-    substituteInPlace src/{main.rs,services/get.rs,services/utils.rs} \
-      --replace-fail "./frontend/" "${placeholder "out"}/share/chhoto-url/frontend/"
-    substituteInPlace Cargo.toml \
-      --replace-fail 'rust-version = "1.96"' 'rust-version = "1.95"'
+    substituteInPlace src/utils.rs \
+      --replace-fail '("./frontend", "./frontend-final")' \
+        '("${placeholder "out"}/share/chhoto-url/frontend", "./frontend-final")'
   '';
 
-  cargoHash = "sha256-23nDGYjGW4gL7sKh2YPPxkTUaxIQFRbPtVUVFDUlbHo=";
+  cargoHash = "sha256-AllA3dXFEDPlvVoGyGfKh5SdRQ/3lCOTNt9XpSnvFTI=";
 
   nativeBuildInputs = [ pkg-config ];
 
