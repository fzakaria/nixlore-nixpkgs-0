From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lief: Fix failing build
Date: Tue, 16 Sep 2025 15:27:40 +0000
Message-ID: <443471.patch.0898e7bc0d41@nixpkgs.nixlore.dev>
In-Reply-To: <443471@nixpkgs.nixlore.dev>
References: <443471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443471/commits/0898e7bc0d416f2af0a55a089fcbba417c622309
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lief/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
index dbee168fa05a..bb1cfa8adf7f 100644
--- a/pkgs/by-name/li/lief/package.nix
+++ b/pkgs/by-name/li/lief/package.nix
@@ -47,7 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     scikit-build-core
   ];
 
-  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+  cmakeFlags = [
+    (lib.cmakeBool "LIEF_PYTHON_API" true)
+    (lib.cmakeBool "LIEF_EXAMPLES" false)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
 
   postBuild = ''
     pushd ../api/python
@@ -61,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
+  pythonImportsCheck = [ "lief" ];
+
   meta = with lib; {
     description = "Library to Instrument Executable Formats";
     homepage = "https://lief.quarkslab.com/";
