From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.hipfort: apply patch for CMake 4
Date: Sat, 20 Sep 2025 00:35:01 +0000
Message-ID: <444477.patch.331182ac629f@nixpkgs.nixlore.dev>
In-Reply-To: <444477@nixpkgs.nixlore.dev>
References: <444477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444477/commits/331182ac629f87eb6205f0c5b17fffa6aa1d2f6c
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hipfort accidentally set too restrictive a cmake_minimum_required version
in its bin/CMakeLists.txt

Applying only the bin/ part of the patch as a) that's all that's needed
b) the rest doesn't apply cleanly due to other changes
---
 pkgs/development/rocm-modules/6/hipfort/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/hipfort/default.nix b/pkgs/development/rocm-modules/6/hipfort/default.nix
index e4c60cade6b7..7a803c1fe3b0 100644
--- a/pkgs/development/rocm-modules/6/hipfort/default.nix
+++ b/pkgs/development/rocm-modules/6/hipfort/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchFromGitHub,
   rocmUpdateScript,
   cmake,
@@ -19,6 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Nks1+0X8bLtZ9HqZXJOtrAWQlJquMH+feuu1stf/9Vo=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "hipfort-fix-cmake-4.patch";
+      url = "https://github.com/ROCm/hipfort/commit/75552c7ec48e3bd6a914c57c9475ec573ccb37d9.patch";
+      hash = "sha256-S9r1V6cUo9QbKbu/NK4wIvXMV6BFv7+/n9mjCScVk40=";
+      includes = [ "bin/*" ];
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     rocm-cmake
