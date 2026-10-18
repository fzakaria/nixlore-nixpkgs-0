From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flashrom: use gitMinimal, strictDeps, structuredAttrs, modernize
Date: Sun, 18 Oct 2026 12:09:24 +0000
Message-ID: <575585.patch.3170a22b11a9@nixpkgs.nixlore.dev>
In-Reply-To: <575585@nixpkgs.nixlore.dev>
References: <575585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575585/commits/3170a22b11a9b637e81c78c0774aa4a08d3bb9bc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashrom/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flashrom/package.nix b/pkgs/by-name/fl/flashrom/package.nix
index 9c41da63efbb..7bea3e2a0515 100644
--- a/pkgs/by-name/fl/flashrom/package.nix
+++ b/pkgs/by-name/fl/flashrom/package.nix
@@ -14,7 +14,7 @@
   pkg-config,
   sphinx,
   jlinkSupport ? false,
-  git,
+  gitMinimal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,13 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    git
+    gitMinimal
     meson
     ninja
     pkg-config
     sphinx
     bash-completion
   ];
+
   buildInputs = [
     openssl
     cmocka
@@ -41,11 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     libusb1
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pciutils ]
-  ++ lib.optional jlinkSupport libjaylink;
+  ++ lib.optionals jlinkSupport [ libjaylink ];
+
+  strictDeps = true;
 
   postPatch = ''
     substituteInPlace util/flashrom_udev.rules \
-      --replace 'GROUP="plugdev"' 'TAG+="uaccess", TAG+="udev-acl"'
+      --replace-fail 'GROUP="plugdev"' 'TAG+="uaccess", TAG+="udev-acl"'
   '';
 
   mesonFlags = [
@@ -67,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-Wno-gnu-folding-constant";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.flashrom.org";
     description = "Utility for reading, writing, erasing and verifying flash ROM chips";
