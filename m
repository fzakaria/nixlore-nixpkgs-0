From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: fix build warnings
Date: Wed, 30 Sep 2026 20:07:03 +0000
Message-ID: <568773.patch.f6d284448c90@nixpkgs.nixlore.dev>
In-Reply-To: <568773@nixpkgs.nixlore.dev>
References: <568773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568773/commits/f6d284448c9029c0197e79cdf65f31398a0d7995
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 844ba190a7da..0faad4e767d0 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -54,6 +54,7 @@
   libtiff,
   libwebp,
   libxml2,
+  libxslt,
   lua5_4,
   onnxruntime,
   util-linux,
@@ -97,6 +98,7 @@ stdenv.mkDerivation rec {
     cmake
     desktop-file-utils
     intltool
+    libxslt # xsltproc, used by tools/generate_styles_string.sh
     llvmPackages.llvm
     ninja
     perl
@@ -173,7 +175,10 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   cmakeFlags = [
+    # Prevents -march=native.
+    "-DBINARY_PACKAGE_BUILD=1"
     "-DBUILD_USERMANUAL=False"
+    "-DRAWSPEED_MARCH=-mtune=generic"
   ]
   ++ lib.optionals withAi [
     (lib.cmakeBool "USE_AI" true)
