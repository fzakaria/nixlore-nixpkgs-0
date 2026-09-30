From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] music-assistant: 2.11.0rc4 -> 2.11.0rc5
Date: Wed, 30 Sep 2026 16:36:49 +0000
Message-ID: <568727.patch.827fb5defa55@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/827fb5defa559e50ac6edeb5f4bc107b789bbd3b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/frontend.nix  | 4 ++--
 pkgs/by-name/mu/music-assistant/package.nix   | 8 ++++----
 pkgs/by-name/mu/music-assistant/providers.nix | 2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 95d76a05fd28..ab9b02a4890e 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "music-assistant-frontend";
-  version = "2.17.393";
+  version = "2.17.394";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "frontend";
     tag = finalAttrs.version;
-    hash = "sha256-wApNR1ZqjJvYsVrGnHAgz3omJy1PwzwQDlSa1rcVcCY=";
+    hash = "sha256-kmJzIqa8Hg0n8EOVoYINXlwQQa8X+ugvt9aqN7nKlGE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index f991c027e205..eb6759e92acf 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -26,10 +26,10 @@ let
       music-assistant-frontend = final.callPackage ./frontend.nix { };
 
       music-assistant-models = prev.music-assistant-models.overridePythonAttrs (oldAttrs: {
-        version = "1.1.260";
+        version = "1.1.261";
 
         src = oldAttrs.src.override {
-          hash = "sha256-ucTI/efzPjyY5QOtKnnm3m8ZDR0ph9y3blTltQUm3XM=";
+          hash = "sha256-Obm7pc+gRoMm65fnO8YdfaJUBA/vvDh2j4w/TsAMbZg=";
         };
       });
 
@@ -53,14 +53,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.11.0rc4";
+  version = "2.11.0rc5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-zvmLJOKR1dreoLITfLaxiZjUpbberMd2Ga3FLNe9Ha4=";
+    hash = "sha256-2FGUuX2iNrhWnhBROMR84Ml/uccy7lHT0atGm7iQtqM=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 8fc659fac4c5..8b5e87237753 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.11.0rc4";
+  version = "2.11.0rc5";
   builtinProviders = [
     "builtin"
     "coverartarchive"
