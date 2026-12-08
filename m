From: =?utf-8?q?Luukas_P=C3=B6rtfors?= <lajp@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitsas: 5.11.1 -> 5.12
Date: Tue, 08 Dec 2026 10:38:32 +0000
Message-ID: <599167.patch.7283ddad0efe@nixpkgs.nixlore.dev>
In-Reply-To: <599167@nixpkgs.nixlore.dev>
References: <599167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599167/commits/7283ddad0efebda63b5097f0334138d12a658733
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2e38e079df321bafad4c9e5e00fd3bd186ffb4e)
---
 pkgs/by-name/ki/kitsas/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index d54b1f68ad55..020de76af92a 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kitsas";
-  version = "5.11.1";
+  version = "5.12";
 
   src = fetchFromGitHub {
     owner = "artoh";
     repo = "kitupiikki";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ZU6b7Yl/dE0vk8UfyEVXtpt4ANnuKInvJ/RZYbIZj+Y=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-Y+DmyYa/PGe52xcKb8MYLzZrEzKGV4F57X036kM0f50=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
   qmakeFlags = [ "../kitsas/kitsas.pro" ];
 
   installPhase =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
+    "runHook preInstall\n"
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications
       mv kitsas.app $out/Applications
     ''
@@ -52,10 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
       install -Dm644 ../kitsas.svg -t $out/share/icons/hicolor/scalable/apps
       install -Dm644 ../kitsas.png -t $out/share/icons/hicolor/256x256/apps
       install -Dm644 ../kitsas.desktop -t $out/share/applications
-    '';
+    ''
+    + "runHook postInstall";
 
   meta = {
-    changelog = "https://github.com/artoh/kitupiikki/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/artoh/kitupiikki/releases/tag/v.${finalAttrs.version}";
     description = "Accounting tool suitable for Finnish associations and small business";
     homepage = "https://github.com/artoh/kitupiikki";
     license = lib.licenses.gpl3Plus;
