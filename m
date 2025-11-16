From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotpatch: Fix minimum cmake requirement
Date: Sun, 16 Nov 2025 12:54:04 +0000
Message-ID: <462223.patch.74e3d6ced9fd@nixpkgs.nixlore.dev>
In-Reply-To: <462223@nixpkgs.nixlore.dev>
References: <462223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462223/commits/74e3d6ced9fdf66ae6229d1df7ce5b9c5a5140f6
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hotpatch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ho/hotpatch/package.nix b/pkgs/by-name/ho/hotpatch/package.nix
index b1b2ae543716..79a195b575bf 100644
--- a/pkgs/by-name/ho/hotpatch/package.nix
+++ b/pkgs/by-name/ho/hotpatch/package.nix
@@ -34,6 +34,12 @@ stdenv.mkDerivation rec {
 
   patches = [ ./no-loader-test.patch ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.6 FATAL_ERROR)' \
+      'cmake_minimum_required(VERSION 4.0)'
+  '';
+
   meta = with lib; {
     description = "Hot patching executables on Linux using .so file injection";
     mainProgram = "hotpatcher";
