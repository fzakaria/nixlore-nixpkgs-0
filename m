From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cpp-hocon: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 01:47:21 +0000
Message-ID: <452446.patch.6ce88cf89ffb@nixpkgs.nixlore.dev>
In-Reply-To: <452446@nixpkgs.nixlore.dev>
References: <452446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452446/commits/6ce88cf89ffbf4ebebdb287876376fe224d817d1
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CMake 4 is no longer retro compatible with versions < 3.5
---
 pkgs/by-name/cp/cpp-hocon/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cp/cpp-hocon/package.nix b/pkgs/by-name/cp/cpp-hocon/package.nix
index 7d6a65aa61c9..dcaab234db10 100644
--- a/pkgs/by-name/cp/cpp-hocon/package.nix
+++ b/pkgs/by-name/cp/cpp-hocon/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     sed -i -e '/add_subdirectory(tests)/d' lib/CMakeLists.txt
+
+    # CMake 3.2.2 is deprecated and no longer supported by CMake > 4
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 3.2.2)" \
+      "cmake_minimum_required(VERSION 3.10)"
   '';
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
