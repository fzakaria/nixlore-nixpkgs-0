From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toluapp: fix build against cmake 4
Date: Tue, 07 Oct 2025 03:49:36 +0000
Message-ID: <449345.patch.657b23413aef@nixpkgs.nixlore.dev>
In-Reply-To: <449345@nixpkgs.nixlore.dev>
References: <449345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449345/commits/657b23413aef313360f12554612999f4f85e9b5b
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/toluapp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/toluapp/default.nix b/pkgs/development/tools/toluapp/default.nix
index fbe1416808f7..9d3274df3a54 100644
--- a/pkgs/development/tools/toluapp/default.nix
+++ b/pkgs/development/tools/toluapp/default.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation rec {
     ./headers.patch
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required ( VERSION 2.8 )' \
+      'cmake_minimum_required ( VERSION 4.0 )'
+  '';
+
   meta = with lib; {
     description = "Tool to integrate C/Cpp code with Lua";
     homepage = "http://www.codenix.com/~tolua/";
