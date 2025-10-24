From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendungeons: fix build with cmake4
Date: Fri, 24 Oct 2025 13:49:35 +0000
Message-ID: <455242.patch.b2503469fae5@nixpkgs.nixlore.dev>
In-Reply-To: <455242@nixpkgs.nixlore.dev>
References: <455242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455242/commits/b2503469fae50cae8fbe0b7e3d06b739f7c948a8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendungeons/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index 8af16ad1da9e..ccb6529ebe51 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -46,9 +46,14 @@ stdenv.mkDerivation {
   ];
 
   # source/utils/StackTraceUnix.cpp:122:2: error: #error Unsupported architecture.
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
-    cp source/utils/StackTrace{Stub,Unix}.cpp
-  '';
+  postPatch =
+    lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+      cp source/utils/StackTrace{Stub,Unix}.cpp
+    ''
+    + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+    '';
 
   strictDeps = true;
 
