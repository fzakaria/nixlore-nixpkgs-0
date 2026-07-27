From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activate-linux: 1.1.0 -> 1.2.0
Date: Mon, 27 Jul 2026 03:12:43 +0000
Message-ID: <546152.patch.e9a16e0650cd@nixpkgs.nixlore.dev>
In-Reply-To: <546152@nixpkgs.nixlore.dev>
References: <546152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546152/commits/e9a16e0650cd29d5259e6397de2ad99d30e96d4f
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 1.2.0 switched text rendering to pangocairo for font
fallbacks, so add pango to buildInputs.

Also adapt the install phase to upstream asset changes: res/icon.png
was renamed to res/activate-linux.png, and the desktop file now ships
Icon=activate-linux, making the substituteInPlace patch obsolete.

Add meta.changelog.

Changelog: https://github.com/MrGlockenspiel/activate-linux/releases/tag/v1.2.0
---
 pkgs/by-name/ac/activate-linux/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ac/activate-linux/package.nix b/pkgs/by-name/ac/activate-linux/package.nix
index f76a955d8ddb..5ff130f57f1d 100644
--- a/pkgs/by-name/ac/activate-linux/package.nix
+++ b/pkgs/by-name/ac/activate-linux/package.nix
@@ -12,6 +12,7 @@
   libx11,
   xorgproto,
   cairo,
+  pango,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -20,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "activate-linux";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "MrGlockenspiel";
     repo = "activate-linux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6XnoAoZwAs2hKToWlDqkaGqucmV1VMkEc4QO0G0xmrg=";
+    hash = "sha256-zTZZb4zFbhwZPN1B2c6ZIfiJOGxjXxxIXBBAteIWt1Q=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
@@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cairo
+    pango
     libx11
     libxext
     libxfixes
@@ -60,10 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp activate-linux $out/bin
     cp activate-linux.1 $out/share/man/man1
 
-    install -Dm444 res/icon.png $out/share/icons/hicolor/128x128/apps/activate-linux.png
+    install -Dm444 res/activate-linux.png $out/share/icons/hicolor/128x128/apps/activate-linux.png
     install -Dm444 res/activate-linux.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/activate-linux.desktop \
-      --replace-fail 'Icon=icon' 'Icon=activate-linux'
 
     runHook postInstall
   '';
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "\"Activate Windows\" watermark ported to Linux";
     homepage = "https://github.com/MrGlockenspiel/activate-linux";
+    changelog = "https://github.com/MrGlockenspiel/activate-linux/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       alexnortung
