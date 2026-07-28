From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] casadi: 3.7.2 -> 3.8.0
Date: Tue, 28 Jul 2026 09:46:37 +0000
Message-ID: <546606.patch.ae978228c5de@nixpkgs.nixlore.dev>
In-Reply-To: <546606@nixpkgs.nixlore.dev>
References: <546606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546606/commits/ae978228c5de6dda50b05a79cb0563d29efc3d58
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/casadi/casadi/compare/3.7.2...3.8.0

Changelog: https://github.com/casadi/casadi/releases/tag/3.8.0
---
 pkgs/by-name/ca/casadi/package.nix | 38 ++++++++++--------------------
 1 file changed, 12 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index 73df0e0d930b..00218c5950d3 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -10,7 +10,6 @@
   cplex,
   fatrop,
   fetchFromGitHub,
-  fetchpatch,
   gurobi,
   highs,
   hpipm,
@@ -38,35 +37,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "casadi";
-  version = "3.7.2";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "casadi";
     repo = "casadi";
     tag = finalAttrs.version;
-    hash = "sha256-I6CYtKVvE67NSYH/JGJFP5wHhm1xACctz7uTwOFFihA=";
+    hash = "sha256-kSuNOn55eSaF4admtw4aHmPpdxUS/JDF1yBMrRbPv04=";
   };
 
-  patches = [
-    # Add missing include
-    # ref. https://github.com/casadi/casadi/pull/4192
-    (fetchpatch {
-      url = "https://github.com/casadi/casadi/pull/4192/commits/fc1a83e8db37f328657eabff41f00a9a34d3cc74.patch";
-      hash = "sha256-9GXOtYa/BFq5vp6tE8HxO8xW3ep3my6TPD3FvkDhUUA=";
-    })
-
-    # Fix build with osqp v1
-    # ref. https://github.com/casadi/casadi/pull/4105
-    (fetchpatch {
-      url = "https://github.com/casadi/casadi/pull/4105/commits/cca4eb5d423c9d034f0666f71338063d3f8c9c43.patch";
-      hash = "sha256-pDI9x4yzPj+rjtzZpFKwfSsyE52Jt20izfqo5blkUOA=";
-    })
-    (fetchpatch {
-      url = "https://github.com/casadi/casadi/pull/4105/commits/6035a95e48088928134c3827ab90a2a3a82b1389.patch";
-      hash = "sha256-1nOcCLXVwFBRH/abAhTly28+1oNjDumJCjT0NyRAgz0=";
-    })
-  ];
-
   postPatch = ''
     # fix case of hpipmConfig.cmake
     substituteInPlace CMakeLists.txt --replace-fail \
@@ -105,6 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
+  ]
+  ++ lib.optionals pythonSupport [
+    python3Packages.python
+    swig
   ];
 
   buildInputs = [
@@ -140,13 +123,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals pythonSupport [
     python3Packages.numpy
-    python3Packages.python
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    llvmPackages.openmp
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "WITH_PYTHON" pythonSupport)
-    (lib.cmakeBool "WITH_PYTHON3" pythonSupport)
     # We don't mind always setting this cmake variable, it will be read only if
     # pythonSupport is enabled.
     "-DPYTHON_PREFIX=${placeholder "out"}/${python3Packages.python.sitePackages}"
@@ -200,6 +183,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Symbolic framework for numeric optimization";
     longDescription = ''
