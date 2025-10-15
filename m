From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bambu-studio: fix CMake 4.0 build faliure
Date: Wed, 15 Oct 2025 05:05:43 +0000
Message-ID: <452159.patch.9ea73ed5e3bf@nixpkgs.nixlore.dev>
In-Reply-To: <452159@nixpkgs.nixlore.dev>
References: <452159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452159/commits/9ea73ed5e3bffb998cf0464117e60996566b20a7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambu-studio/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index a89a04422834..7e66662011dd 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -119,6 +119,27 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/no-osmesa.patch
   ];
 
+  # Please remove CMake patches after the upstream issue gets resolved.
+  # https://github.com/bambulab/BambuStudio/issues/8415
+  postPatch = ''
+    substituteInPlace src/{admesh,boost,clipper,miniz,glu-libtess,Shiny,semver,imgui,imguizmo}/CMakeLists.txt \
+      --replace-fail \
+      'cmake_minimum_required(VERSION 2.8.12)' \
+      'cmake_minimum_required(VERSION 3.5)'
+
+    substituteInPlace src/{minilzo,qhull}/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.6)' \
+      'cmake_minimum_required(VERSION 3.5)'
+
+    substituteInPlace cmake/modules/FindOpenVDB.cmake --replace-fail \
+      'cmake_minimum_required(VERSION 3.3)' \
+      'cmake_minimum_required(VERSION 3.5)'
+
+    substituteInPlace src/libigl/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.0)' \
+      'cmake_minimum_required(VERSION 3.5)'
+  '';
+
   doCheck = true;
   checkInputs = [ gtest ];
 
