From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libamplsolver: 20211109 -> 1.0.1
Date: Sun, 08 Mar 2026 03:25:46 +0000
Message-ID: <497786.patch.b21b0ab66bd0@nixpkgs.nixlore.dev>
In-Reply-To: <497786@nixpkgs.nixlore.dev>
References: <497786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497786/commits/b21b0ab66bd0532ae776b349519cffdf20aaf3fa
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libamplsolver/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libamplsolver/package.nix b/pkgs/by-name/li/libamplsolver/package.nix
index 129307101b48..e836cc9a5741 100644
--- a/pkgs/by-name/li/libamplsolver/package.nix
+++ b/pkgs/by-name/li/libamplsolver/package.nix
@@ -2,16 +2,19 @@
   lib,
   stdenv,
   substitute,
-  fetchurl,
+  fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libamplsolver";
-  version = "20211109";
+  version = "1.0.1";
 
-  src = fetchurl {
-    url = "https://ampl.com/netlib/ampl/solvers.tgz";
-    sha256 = "sha256-LVmScuIvxmZzywPSBl9T9YcUBJP7UFAa3eWs9r4q3JM=";
+  src = fetchFromGitHub {
+    owner = "ampl";
+    repo = "asl";
+    rootDir = "src/solvers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D1hB5z6r4n6+u1oWclhIst1mXDvObmOsh1j0uocairQ=";
   };
 
   patches = [
@@ -25,6 +28,10 @@ stdenv.mkDerivation {
     })
   ];
 
+  preConfigure = ''
+    chmod u+x configure configurehere
+  '';
+
   env = {
     # For non-trapping FP architectures like loongarch64 and riscv64
     NIX_CFLAGS_COMPILE = lib.optionalString (
@@ -59,4 +66,4 @@ stdenv.mkDerivation {
     # generates header at compile time
     broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
-}
+})
