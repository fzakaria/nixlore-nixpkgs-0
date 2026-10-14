From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 3.15.0 -> 3.16.0
Date: Wed, 14 Oct 2026 12:17:28 +0000
Message-ID: <573986.patch.af4949dbd1eb@nixpkgs.nixlore.dev>
In-Reply-To: <573986@nixpkgs.nixlore.dev>
References: <573986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573986/commits/af4949dbd1eb106d655d0467ba133d1c3102b314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/3.15.0...3.16.0

Changelog: https://mujoco.readthedocs.io/en/3.16.0/changelog.html

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mu/mujoco/package.nix                   | 12 ++++++------
 .../python-modules/mujoco-warp/default.nix           |  2 +-
 pkgs/development/python-modules/mujoco/default.nix   |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 651669fcdb8f..d09bfc40f004 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -38,8 +38,8 @@ let
     eigen3 = fetchFromGitLab {
       owner = "libeigen";
       repo = "eigen";
-      rev = "087757ad50159b5bd86ab73e4df34e6b4ea74258";
-      hash = "sha256-TkL3tRL+hw7zHO3NUviaKDNUsrZQJJ+LqeQWaFl5TpU=";
+      rev = "b1f8b0c3b8db9c3711349144acf951226700ddb4";
+      hash = "sha256-R8VxOEjJvkBCcQRWpTi9oWI3Mhxp31wrOcQ2IQN3GIw=";
     };
     googletest = fetchFromGitHub {
       owner = "google";
@@ -50,8 +50,8 @@ let
     miniz = fetchFromGitHub {
       owner = "richgel999";
       repo = "miniz";
-      rev = "d10b03cc73475af673df40f06e5cefd1d5f940d9";
-      hash = "sha256-hRB/0TVVQjr4VwjozfRnYKUJfeqO+1PNfdvP/rrOCR4=";
+      rev = "77d0dce8627735138c51770d1799a1ef48f2117d";
+      hash = "sha256-/MAJWZXZ+pbelFduGE75rK/x9qEzxSFEj8RJWe3JUv0=";
     };
     qhull = fetchFromGitHub {
       owner = "qhull";
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "3.15.0";
+  version = "3.16.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-o3WtBj64YZ3oqqOih5lMtdL8jxLj+1Hwu0GfMbOOYfg=";
+    hash = "sha256-pL4wtmbsRuOWsS1vfThThxvIU8EFtYU9ITaMSrSjA3I=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index 91e23db165b8..ba5689ce70fe 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BIKz7k7r9TPzbP7V6CxbJdHW1C3wJnL6R4Olmx3CGIA=";
+    hash = "sha256-oERRAW6Y5EmI5xoRqLBi11te7idx0rh6YRvcrxsJIlM=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index 129452ef6db2..2fa6471e1a78 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   # in the project's CI.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-JqgL8mwxzFkiGrIHT5NkmnvuDbh/hkYgKZXcIGWiHn4=";
+    hash = "sha256-dqXof4nGjmYWUZkUzYrAbcC2DNkQjvSu+S4+UG9Z3FM=";
   };
 
   nativeBuildInputs = [ cmake ];
