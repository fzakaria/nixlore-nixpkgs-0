From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.blosc2: 3.12.2 -> 4.1.2
Date: Thu, 29 Jan 2026 21:12:15 +0000
Message-ID: <485138.patch.f01e4c84a49e@nixpkgs.nixlore.dev>
In-Reply-To: <485138@nixpkgs.nixlore.dev>
References: <485138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485138/commits/f01e4c84a49eec21438eb56987022b76a1fc7717
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blosc2/default.nix         | 80 ++++++++++++++++---
 1 file changed, 71 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index b0c754f05411..1cd4e3187cd6 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -31,17 +31,46 @@
   runTorchTests ? lib.meta.availableOn stdenv.hostPlatform torch,
 }:
 
+let
+  sleefRev = "7623d6cfa2712462880fa63a4d0f0b5f775d1a83";
+  miniexprRev = "37bf6982bf9619036b47f095b7005bc3c87a7447";
+  tinyccRev = "41208bdc85612042f363f425cda4601b3ed90d64";
+in
 buildPythonPackage rec {
   pname = "blosc2";
-  version = "3.12.2";
+  version = "4.1.2";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "Blosc";
-    repo = "python-blosc2";
-    tag = "v${version}";
-    hash = "sha256-t2tf8s2WwG4vEQbh8HACMtUjVrwmGby1yKd+IlL39PY=";
-  };
+  srcs = [
+    (fetchFromGitHub {
+      owner = "Blosc";
+      repo = "python-blosc2";
+      tag = "v${version}";
+      hash = "sha256-z5g3OXSKKR/2yQ5n1hb+br009xaX8C7HxbDDLVfSYNw=";
+    })
+    (fetchFromGitHub {
+      name = "miniexpr";
+      owner = "Blosc";
+      repo = "miniexpr";
+      rev = miniexprRev;
+      hash = "sha256-3YLdAZFYEtmENuQgDiitU3kw8JmW+V03zFSGXV3FwqE=";
+    })
+    (fetchFromGitHub {
+      name = "sleef";
+      owner = "shibatch";
+      repo = "sleef";
+      rev = sleefRev;
+      hash = "sha256-a0OB2gQI8RlR7liXdlOZo4xDl3f2p9thrCm8CwD2jRM=";
+    })
+    (fetchFromGitHub {
+      name = "tinycc";
+      owner = "Blosc";
+      repo = "minicc";
+      rev = tinyccRev;
+      hash = "sha256-lj0BC/A+Kv/VloLhFe3hmrdZ6QWv6mSrMn8HdHS9PfI=";
+    })
+  ];
+  sourceRoot = "source";
 
   nativeBuildInputs = [
     cmake
@@ -49,8 +78,39 @@ buildPythonPackage rec {
     pkg-config
   ];
 
+  # perform parameter expansion for CMAKE_ARGS
+  preUnpack =
+    let
+      cmakeArgs = toString [
+        (lib.cmakeBool "USE_SYSTEM_BLOSC2" true)
+        (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MINIEXPR" "$PWD/miniexpr")
+        (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SLEEF" "$PWD/sleef")
+        (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TINYCC" "$PWD/tinycc")
+      ];
+    in
+    ''
+      export CMAKE_ARGS="${cmakeArgs}"
+    '';
+  postUnpack = ''
+    # ensure our separately pinned versions correspond to those in source
+    if ! grep -F '${miniexprRev}' source/CMakeLists.txt ; then
+      echo 'Expected to find ${miniexprRev} in source/CMakeLists.txt:' \
+        'has miniexpr source been updated to match pinned version?'
+      exit 1
+    fi
+    if ! grep -F '${sleefRev}' miniexpr/CMakeLists.txt ; then
+      echo 'Expected to find ${sleefRev} in miniexpr/CMakeLists.txt:' \
+        'has sleef source been updated to match pinned version?'
+      exit 1
+    fi
+    if ! grep -F '${tinyccRev}' miniexpr/CMakeLists.txt ; then
+      echo 'Expected to find ${tinyccRev} in miniexpr/CMakeLists.txt:' \
+        'has tinycc source been updated to match pinned version?'
+      exit 1
+    fi
+  '';
+
   dontUseCmakeConfigure = true;
-  env.CMAKE_ARGS = lib.cmakeBool "USE_SYSTEM_BLOSC2" true;
 
   build-system = [
     cython
@@ -83,6 +143,8 @@ buildPythonPackage rec {
   disabledTests = [
     # attempts external network requests
     "test_with_remote"
+    # segfaults, but only under nix sandbox
+    "test_dsl_save_clamp"
   ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     # https://github.com/Blosc/python-blosc2/issues/551
@@ -102,7 +164,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python wrapper for the extremely fast Blosc2 compression library";
     homepage = "https://github.com/Blosc/python-blosc2";
-    changelog = "https://github.com/Blosc/python-blosc2/releases/tag/${src.tag}";
+    changelog = "https://github.com/Blosc/python-blosc2/releases/tag/${(builtins.head srcs).name}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ris ];
   };
