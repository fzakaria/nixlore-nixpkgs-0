From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] tinygltf: unvendor json & stb
Date: Sun, 21 Sep 2025 22:00:02 +0000
Message-ID: <445078.patch.974b7b39d7c2@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078/commits/974b7b39d7c2160c5ec33df951d9e6be4ad2fcd7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jopejoe1 <34899572+jopejoe1@users.noreply.github.com>
---
 pkgs/by-name/ti/tinygltf/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix
index 564114244456..c9bf9ad7ec82 100644
--- a/pkgs/by-name/ti/tinygltf/package.nix
+++ b/pkgs/by-name/ti/tinygltf/package.nix
@@ -1,8 +1,16 @@
 {
   lib,
+
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
+
+  # nativeBuildInputs
   cmake,
+
+  # propagatedBuildInputs
+  nlohmann_json,
+  stb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +28,17 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  propagatedBuildInputs = [
+    nlohmann_json
+    stb
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "TINYGLTF_INSTALL_VENDOR" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Header only C++11 tiny glTF 2.0 library";
     homepage = "https://github.com/syoyo/tinygltf";
