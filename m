From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujoco: add libGL to propagatedBuildInputs
Date: Tue, 17 Mar 2026 17:48:16 +0000
Message-ID: <500777.patch.32e0cc1880cc@nixpkgs.nixlore.dev>
In-Reply-To: <500777@nixpkgs.nixlore.dev>
References: <500777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500777/commits/32e0cc1880cc60a618ac7dae848857b1c75f2eec
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed when consuming MuJoCo with `find_package(mujoco)` as it
explicitely checks for `find_dependency(OpenGL)` in its
`mujocoConfig.cmake` file
---
 pkgs/by-name/mu/mujoco/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 5659b7baffe1..61d7930e65ce 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -6,6 +6,7 @@
   gitMinimal,
   fetchFromGitLab,
   glfw,
+  libGL,
   glm,
   spdlog,
   cereal,
@@ -109,6 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
     glfw
   ];
 
+  propagatedBuildInputs = [
+    # consuming MuJoCo through cmake find_package requires libGL
+    libGL
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "MUJOCO_SIMULATE_USE_SYSTEM_GLFW" true)
     (lib.cmakeBool "MUJOCO_SAMPLES_USE_SYSTEM_GLFW" true)
