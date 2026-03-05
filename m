From: "sebastianpetrovski" <hello@sebastianpetrovski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] litellm: 1.80.0 -> 1.81.14
Date: Thu, 05 Mar 2026 23:17:02 +0000
Message-ID: <497015.patch.92fd556bef31@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015/commits/92fd556bef31ac7f9105e501e3434f2849ec075b
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also sets LITELLM_UI_PATH for the NixOS service to avoid runtime attempts to
modify UI files in the read-only Nix store.

🤖 Generated with [eca](https://eca.dev)

Co-Authored-By: eca <noreply@eca.dev>
---
 nixos/modules/services/misc/litellm.nix             | 12 ++++++++++--
 pkgs/development/python-modules/litellm/default.nix |  6 +++---
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index 63df4eb40fb0..3adea54e4654 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -137,7 +137,15 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      environment = cfg.environment;
+      environment =
+        {
+          # LiteLLM will try to "restructure" (rewrite) its packaged UI files on startup
+          # to support extensionless routes (e.g. `/ui/login`). In Nix builds the packaged
+          # UI lives in the read-only Nix store, so point it at a writable runtime path.
+          LITELLM_NON_ROOT = "true";
+          LITELLM_UI_PATH = "${cfg.stateDir}/ui";
+        }
+        // cfg.environment;
 
       serviceConfig =
         let
@@ -147,7 +155,7 @@ in
           ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${configFile}";
           EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
           WorkingDirectory = cfg.stateDir;
-          StateDirectory = "litellm";
+          StateDirectory = [ "litellm" "litellm/ui" ];
           RuntimeDirectory = "litellm";
           RuntimeDirectoryMode = "0755";
           PrivateTmp = true;
diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 741d39146501..8ed04adfb976 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -50,14 +50,14 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.80.0";
+  version = "1.81.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
-    tag = "v${version}-stable.1";
-    hash = "sha256-W1tckXXQ9PlqTW5S4ml0X5rcPXSCioubDaSkQxHQrMY=";
+    tag = "v${version}-stable";
+    hash = "sha256-1QYqTsTOynLrLmjzYL4TPxwKagFKFXIQbQ1rfw8TXjc=";
   };
 
   build-system = [ poetry-core ];
