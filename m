From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxing-cpp: 2.3.0 -> 3.0.2
Date: Mon, 16 Mar 2026 16:24:57 +0000
Message-ID: <500446.patch.cfc7a9a15891@nixpkgs.nixlore.dev>
In-Reply-To: <500446@nixpkgs.nixlore.dev>
References: <500446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500446/commits/cfc7a9a15891dc620c1c4a8237b62a559963dd4c
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing-cpp/package.nix                 | 10 +++++++---
 pkgs/development/python-modules/zxing-cpp/default.nix |  2 +-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 684152b4d73c..4cd4b5d49a25 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -6,21 +6,25 @@
   python3,
   stdenv,
   libzint,
+  stb,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zxing-cpp";
-  version = "2.3.0";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "zxing-cpp";
     repo = "zxing-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e3nSxjg8p+1DEUbZOh4C2zfnA6iGhNJMPiIe2oJEbRo=";
+    hash = "sha256-ZtjvHBnuPJkc9kU998jH7IPlX3jF/RGtLNWDzsb0v4A=";
   };
 
   nativeBuildInputs = [
     cmake
+    pkg-config
+    stb
   ];
 
   buildInputs = [
@@ -30,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DZXING_BLACKBOX_TESTS=OFF"
     "-DZXING_DEPENDENCIES=LOCAL"
-    "-DZXING_EXAMPLES=OFF"
+    "-DZXING_EXAMPLES=ON"
     "-DZXING_USE_BUNDLED_ZINT=OFF"
   ];
 
diff --git a/pkgs/development/python-modules/zxing-cpp/default.nix b/pkgs/development/python-modules/zxing-cpp/default.nix
index 35c96d1fa444..4beea5b08f4b 100644
--- a/pkgs/development/python-modules/zxing-cpp/default.nix
+++ b/pkgs/development/python-modules/zxing-cpp/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
     substituteInPlace setup.py \
       --replace-fail "cfg = 'Debug' if self.debug else 'Release'" "cfg = 'Release'" \
-      --replace-fail " '-DVERSION_INFO=' + self.distribution.get_version()]" " '-DVERSION_INFO=' + self.distribution.get_version(), '-DZXING_DEPENDENCIES=LOCAL', '-DZXING_USE_BUNDLED_ZINT=OFF']"
+      --replace-fail "f'-DPython_EXECUTABLE={sys.executable}'," "f'-DPython_EXECUTABLE={sys.executable}', '-DZXING_DEPENDENCIES=LOCAL', '-DZXING_USE_BUNDLED_ZINT=OFF',"
   '';
 
   dontUseCmakeConfigure = true;
