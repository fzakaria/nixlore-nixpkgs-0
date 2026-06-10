From: =?utf-8?q?Danilo_B=C3=BCrger?= <info@danilobuerger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink1-tool: support darwin
Date: Wed, 10 Jun 2026 10:26:32 +0000
Message-ID: <530303.patch.8bb89f4fad6e@nixpkgs.nixlore.dev>
In-Reply-To: <530303@nixpkgs.nixlore.dev>
References: <530303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530303/commits/8bb89f4fad6e5ac1bc5db4aacebad0a511ed47d8
X-GitHub-Login: danilobuerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blink1-tool/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blink1-tool/package.nix b/pkgs/by-name/bl/blink1-tool/package.nix
index a039cb325f3f..30f840cd5acd 100644
--- a/pkgs/by-name/bl/blink1-tool/package.nix
+++ b/pkgs/by-name/bl/blink1-tool/package.nix
@@ -21,10 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace Makefile \
       --replace "@git submodule update --init" "true"
+    substituteInPlace Makefile \
+      --replace-fail "INSTALL = install''\n" "INSTALL = install -D''\n"
+  ''
+  # Drop the hardcoded universal-binary flags so we build a single-arch.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Makefile \
+      --replace-fail "-arch x86_64 -arch arm64" ""
   '';
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libusb1 ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libusb1 ];
 
   makeFlags = [
     "GIT_TAG_RAW=v${finalAttrs.version}"
@@ -42,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://blink1.thingm.com/";
     license = with lib.licenses; [ cc-by-sa-40 ];
     maintainers = with lib.maintainers; [ cransom ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "blink1-tool";
   };
 })
