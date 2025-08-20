From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.units-llnl: set cmakeFlags directly
Date: Wed, 20 Aug 2025 18:39:33 +0000
Message-ID: <435351.patch.8d9afa0e85fa@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/8d9afa0e85faf27a66897647343b1b7b279de0d3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using scikit-build-core's setup hook.
---
 .../development/python-modules/units-llnl/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/units-llnl/default.nix b/pkgs/development/python-modules/units-llnl/default.nix
index 03d0cfda1515..f04d3c73f7f2 100644
--- a/pkgs/development/python-modules/units-llnl/default.nix
+++ b/pkgs/development/python-modules/units-llnl/default.nix
@@ -36,14 +36,9 @@ buildPythonPackage {
     ninja
   ];
   dontUseCmakeConfigure = true;
-  env = {
-    SKBUILD_CMAKE_ARGS = lib.strings.concatStringsSep ";" (
-      cmakeFlags
-      ++ [
-        (lib.cmakeBool "UNITS_BUILD_PYTHON_LIBRARY" true)
-      ]
-    );
-  };
+  cmakeFlags = cmakeFlags ++ [
+    (lib.cmakeBool "UNITS_BUILD_PYTHON_LIBRARY" true)
+  ];
 
   # Also upstream turns off testing for the python build so it seems, see:
   # https://github.com/LLNL/units/blob/v0.13.1/pyproject.toml#L65-L66 However
