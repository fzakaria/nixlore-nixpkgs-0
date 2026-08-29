From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmputil: 1.1.0 -> 1.2.0
Date: Sat, 29 Aug 2026 09:03:29 +0000
Message-ID: <557637.patch.6d6105fb80af@nixpkgs.nixlore.dev>
In-Reply-To: <557637@nixpkgs.nixlore.dev>
References: <557637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557637/commits/6d6105fb80af024992a9e63e79902ce9afc5a485
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmputil/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
index 06424a08a9ae..0e5219a009fc 100644
--- a/pkgs/by-name/bm/bmputil/package.nix
+++ b/pkgs/by-name/bm/bmputil/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "bmputil";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromCodeberg {
     owner = "blackmagic-debug";
     repo = "bmputil";
     tag = "v${version}";
-    hash = "sha256-ZD/JXsx52U+O3FazRc9xnShx34fxTXcD2zhW5mgSYtU=";
+    hash = "sha256-WX26rDFLWtEG/BvVwPjsY3X1ebvNseEpdgJRGMynyBo=";
   };
 
-  cargoHash = "sha256-/I1chzqnhgky/+cKGhFrdgZvoLGM9P75ga5UDTMOI3Q=";
+  cargoHash = "sha256-Uj+TLD1SGx5lFFhSDKRr6iMg4QnjgE1+1KbXTi/5iCI=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -32,8 +32,6 @@ rustPlatform.buildRustPackage rec {
     install -Dm 444 ${blackmagic.src}/driver/99-blackmagic-plugdev.rules $out/lib/udev/rules.d/99-blackmagic-plugdev.rules
   '';
 
-  doCheck = false; # fails at least 1 test
-
   nativeInstallCheckInputs = [
     versionCheckHook
     udevCheckHook
@@ -41,8 +39,8 @@ rustPlatform.buildRustPackage rec {
   doInstallCheck = true;
 
   meta = {
-    description = "Black Magic Probe Firmware Manager";
-    homepage = "https://github.com/blackmagic-debug/bmputil";
+    description = "Black Magic Probe companion utility";
+    homepage = "https://codeberg.org/blackmagic-debug/bmputil";
     license = with lib.licenses; [
       mit
       asl20
