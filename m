From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clblast: fix build with CMake 4
Date: Sun, 05 Oct 2025 16:36:34 +0000
Message-ID: <448902.patch.a1190a306959@nixpkgs.nixlore.dev>
In-Reply-To: <448902@nixpkgs.nixlore.dev>
References: <448902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448902/commits/a1190a306959dc135cbb41119b65e5b8a57f3cc1
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying upstream patch from
https://github.com/CNugteren/CLBlast/commit/dd714f1b72aa8c341e5a27aa9e968b4ecdaf1abb
---
 pkgs/by-name/cl/clblast/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cl/clblast/package.nix b/pkgs/by-name/cl/clblast/package.nix
index 8f93b2d236a5..c1f9cd6e7336 100644
--- a/pkgs/by-name/cl/clblast/package.nix
+++ b/pkgs/by-name/cl/clblast/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchFromGitHub,
   cmake,
   ninja,
@@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-fzenYFCAQ0B2NQgh5OaErv/yNEzjznB6ogRapqfL6P4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "clblast-fix-cmake4.patch";
+      url = "https://github.com/CNugteren/CLBlast/commit/dd714f1b72aa8c341e5a27aa9e968b4ecdaf1abb.patch";
+      includes = [ "CMakeLists.txt" ];
+      hash = "sha256-AVFzEdj1CaVSJxOcn5PoqFb+b8k5YgSMD3VhvHeBd7o=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
