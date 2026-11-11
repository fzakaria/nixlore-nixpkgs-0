From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 4.0.0 -> 4.0.1
Date: Wed, 11 Nov 2026 15:48:45 +0000
Message-ID: <586782.patch.807b65495f05@nixpkgs.nixlore.dev>
In-Reply-To: <586782@nixpkgs.nixlore.dev>
References: <586782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586782/commits/807b65495f05a08d00e0064c71ca3ed67f2443a7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/4.0.0...4.0.1

Changelog: https://mujoco.readthedocs.io/en/4.0.1/changelog.html
---
 pkgs/by-name/mu/mujoco/package.nix                  |  8 ++++----
 .../python-modules/mujoco-core/default.nix          |  2 +-
 .../python-modules/mujoco-warp/default.nix          | 13 +++++++++----
 pkgs/development/python-modules/mujoco/default.nix  |  2 +-
 4 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 3709c2102799..a1b49f899469 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -38,8 +38,8 @@ let
     eigen3 = fetchFromGitLab {
       owner = "libeigen";
       repo = "eigen";
-      rev = "1da510b8155f8fa81924616dcc517ecc4202e4d3";
-      hash = "sha256-8Dljp09cMal3CJuRrt9lZFnG/ABmF1kUU/jZ4mr4uu0=";
+      rev = "48f0b66cb2c41a392f88be7485205f71b97b1a16";
+      hash = "sha256-S41bKTjJ9oCzpuAnyPkqfgKMpXb4H4APiVU0xhcuBZk=";
     };
     googletest = fetchFromGitHub {
       owner = "google";
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "4.0.0";
+  version = "4.0.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-Cj4Z5OKzX8gQfSjNrL/EzK2eOkos0ibX3gkZ/qdIhag=";
+    hash = "sha256-xJh8jrgoUTsN8fUjg4Q1IzStq5/SWTVhZUo5PKdiJ5c=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/mujoco-core/default.nix b/pkgs/development/python-modules/mujoco-core/default.nix
index e78c07961b8b..49e5460c9cc3 100644
--- a/pkgs/development/python-modules/mujoco-core/default.nix
+++ b/pkgs/development/python-modules/mujoco-core/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "mujoco_core";
     inherit (finalAttrs) version;
-    hash = "sha256-cwDMIy8nzrhpSqRbJseQZn7r1KBihhVrSblybjvx188=";
+    hash = "sha256-BiiDysA1sbOuanaczNFV7MjwbYwcsATDPgHRyw8Mz0k=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index bc2d5a461d21..382f3bdb03fe 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  mujoco,
   fetchFromGitHub,
 
   # build-system
@@ -10,11 +9,13 @@
   # dependencies
   absl-py,
   etils,
+  mujoco-core,
   numpy,
   warp-lang,
 
   # optional-dependencies
   jax,
+  pillow,
 
   # tests
   pytestCheckHook,
@@ -23,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mujoco-warp";
-  inherit (mujoco) version;
+  inherit (mujoco-core) version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5ICPLgtppFgtsHbk3Ek9weROg5lLtV4CynFFGPm6Qss=";
+    hash = "sha256-f/SNbWrit7mCarA0nhh0nzTe8M0sAFtGvs+KniqLw1o=";
   };
 
   build-system = [
@@ -40,12 +41,16 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     absl-py
     etils
-    mujoco
+    mujoco-core
     numpy
     warp-lang
   ];
 
   optional-dependencies = {
+    viewer = [
+      pillow
+    ]
+    ++ mujoco-core.optional-dependencies.rendering;
     cpu = [
       jax
     ];
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index 835b27cc23c0..2bdd724cc340 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-xQP/cAPdff7hm1da7WpAn7m8Fb+fHEBTiSx5PgW17bM=";
+    hash = "sha256-v2aflEKIA4Vxp527uYyelNS5stl+quXJjPdfdL4vHG0=";
   };
 
   build-system = [ setuptools ];
