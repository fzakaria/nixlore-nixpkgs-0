From: "Rowan Goemans" <goemansrowan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyside6: Add numpy support
Date: Mon, 09 Feb 2026 15:36:18 +0000
Message-ID: <488767.patch.b9ddc3f89784@nixpkgs.nixlore.dev>
In-Reply-To: <488767@nixpkgs.nixlore.dev>
References: <488767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488767/commits/b9ddc3f89784bd0b6e2e4fabcafed20e5a6ed3b9
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken6/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index 4d0f1af1243f..c8c58bc2503d 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -3,6 +3,7 @@
   fetchgit,
   llvmPackages,
   python,
+  numpy,
   cmake,
   autoPatchelfHook,
   stdenv,
@@ -38,12 +39,16 @@ stdenv'.mkDerivation (finalAttrs: {
     python.pkgs.ninja
     python.pkgs.packaging
     python.pkgs.setuptools
+    numpy
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     python.pkgs.qt6.darwinVersionInputs
   ];
 
-  cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+    "-DNUMPY_INCLUDE_DIR=${numpy.coreIncludeDir}"
+  ];
 
   # We intentionally use single quotes around `${BASH}` since it expands from a CMake
   # variable available in this file.
