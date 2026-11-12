From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ente-auth: migrate to finalAttrs
Date: Thu, 12 Nov 2026 12:32:12 +0000
Message-ID: <587171.patch.c8e558f04e48@nixpkgs.nixlore.dev>
In-Reply-To: <587171@nixpkgs.nixlore.dev>
References: <587171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587171/commits/c8e558f04e4874e33df3496ae470dcc6836b3378
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index d5f3264dcca2..b7bdb7dec958 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -15,7 +15,7 @@ let
   simple-icons = fetchFromGitHub (lib.importJSON ./simple-icons.json);
   desktopId = "io.ente.auth";
 in
-flutter347.buildFlutterApplication rec {
+flutter347.buildFlutterApplication (finalAttrs: {
   pname = "ente-auth";
   version = "4.4.26";
 
@@ -23,11 +23,11 @@ flutter347.buildFlutterApplication rec {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "mobile" ];
-    tag = "auth-v${version}";
+    tag = "auth-v${finalAttrs.version}";
     hash = "sha256-gxiOXkjKL7LpOH+p+ZXPCW0931VcykdNX/0mrAkY+OU=";
   };
 
-  sourceRoot = "${src.name}/mobile";
+  sourceRoot = "${finalAttrs.src.name}/mobile";
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   gitHashes = lib.importJSON ./git-hashes.json;
@@ -126,7 +126,7 @@ flutter347.buildFlutterApplication rec {
       Ente's 2FA app. An end-to-end encrypted, cross platform and free app for storing your 2FA codes with cloud backups. Works offline. You can even use it without signing up for an account if you don't want the cloud backups or multi-device sync.
     '';
     homepage = "https://ente.io/auth/";
-    changelog = "https://github.com/ente/ente/releases/tag/auth-v${version}";
+    changelog = "https://github.com/ente/ente/releases/tag/auth-v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       niklaskorz
@@ -140,4 +140,4 @@ flutter347.buildFlutterApplication rec {
       "aarch64-linux"
     ];
   };
-}
+})
