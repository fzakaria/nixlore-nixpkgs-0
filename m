From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx-{bin,metal}: 0.32.0 -> 0.32.4
Date: Sat, 10 Oct 2026 15:26:04 +0000
Message-ID: <572522.patch.4c08d9dd4f28@nixpkgs.nixlore.dev>
In-Reply-To: <572522@nixpkgs.nixlore.dev>
References: <572522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572522/commits/4c08d9dd4f28392426f01302ce7a56f403348cf8
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a Python environment test to catch wheel file collisions.
---
 pkgs/development/python-modules/mlx/bin.nix        |  5 +++++
 .../python-modules/mlx/wheel-sources.nix           | 14 +++++++-------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index d87bc0c55a8e..45637dd8518a 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -82,6 +82,11 @@ buildPythonPackage (finalAttrs: {
       src = finalAttrs.passthru.srcs.testSource;
     }).mlxTest;
 
+  # Check that mlx and mlx-metal can be combined with python.withPackages.
+  # In 0.32.0, both wheels shipped the same Python modules, but their generated
+  # .pyc files embedded different store paths and collided when building the environment.
+  passthru.tests.pythonEnv = python.withPackages (_: [ finalAttrs.finalPackage ]);
+
   meta = {
     description = "Prebuilt MLX wheel for Apple silicon with Metal runtime";
     homepage = "https://github.com/ml-explore/mlx";
diff --git a/pkgs/development/python-modules/mlx/wheel-sources.nix b/pkgs/development/python-modules/mlx/wheel-sources.nix
index 6392b0cdb2a7..7d5aa21e30a3 100644
--- a/pkgs/development/python-modules/mlx/wheel-sources.nix
+++ b/pkgs/development/python-modules/mlx/wheel-sources.nix
@@ -1,34 +1,34 @@
 {
-  version = "0.32.0";
+  version = "0.32.4";
   # Hash of the upstream source used for examples and benchmarks matching the wheel version.
-  testSourceHash = "sha256-yHpTyRf9FOPbdyDWSM7b6VC72STnUpgCMLbDxLbdaqs=";
+  testSourceHash = "sha256-Bs8c1+GvJuUsrB/KrW6Sjfe8noS8P+M7dwBQY0XJtaU=";
 
   mlx = {
     "3.13-aarch64-darwin" = {
       platform = "macosx_14_0_arm64";
       dist = "cp313";
-      hash = "sha256-q7eG7h6WOHWb6CWDIi/H0JxWUO+QrSt8XafRkxqGdtw=";
+      hash = "sha256-xzdfLWrNjHL0E9AYJmrgY4fLnKqzH0dfP/HFYAp8tMU=";
     };
     "3.14-aarch64-darwin" = {
       platform = "macosx_14_0_arm64";
       dist = "cp314";
-      hash = "sha256-LuebH4wsKjKa/JXs59zgvnmNQ/PedxpjcNK5+XArvZo=";
+      hash = "sha256-8ebvRB4eLOVBWQIqj6VZf46k96zyeHUgScT3dLvQUB0=";
     };
   };
 
   mlx-metal = {
     "14" = {
       platform = "macosx_14_0_arm64";
-      hash = "sha256-W2SyCsJLDEAfSJ3gHoIJ7cTTchJSAfGTFObznjhTIqo=";
+      hash = "sha256-gBmy22IlmSZ9ZswWiy8Nv1r5KXkKbDs5E+AOq8QqeUc=";
     };
     "15" = {
       platform = "macosx_15_0_arm64";
-      hash = "sha256-G9lKHOWwOgyJh3Gj51nwEkMAxqtRVRJ5BqHVCx8/zxk=";
+      hash = "sha256-nwo8wm2JckQ02WhJMvxvPk6DZp0qiV2FjtLIpV64Tos=";
     };
     # Includes NAX kernels for supported GPUs running macOS 26.2 or newer.
     "26" = {
       platform = "macosx_26_0_arm64";
-      hash = "sha256-OvdqSY2EgE9mEZgASZ+dFD19/7CHig3Q18KEblhWX9c=";
+      hash = "sha256-UU35LUGiholdJWS0sY9NpFCWvXpKDEfhBC80WtWn+TY=";
     };
   };
 }
