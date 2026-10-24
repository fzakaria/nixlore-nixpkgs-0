From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tilelang: 0.1.13 -> 0.1.15
Date: Sat, 24 Oct 2026 11:14:24 +0000
Message-ID: <578287.patch.4dde8564647e@nixpkgs.nixlore.dev>
In-Reply-To: <578287@nixpkgs.nixlore.dev>
References: <578287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578287/commits/4dde8564647e34e61a571ba8af3ae8cf8bb515e5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tile-ai/tilelang/compare/v0.1.13...v0.1.15

Changelog: https://github.com/tile-ai/tilelang/releases/tag/v0.1.15
---
 pkgs/development/python-modules/tilelang/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
index fd80957d57c8..0f894d39853a 100644
--- a/pkgs/development/python-modules/tilelang/default.nix
+++ b/pkgs/development/python-modules/tilelang/default.nix
@@ -43,7 +43,7 @@
 }:
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "tilelang";
-  version = "0.1.13";
+  version = "0.1.15";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -52,7 +52,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "tilelang";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-mUma33LlPw2bwB+mryshlY5wuVSDmPSMjWmDAefdN/w=";
+    hash = "sha256-2I1GcoFoinm63K5Ebpw/QiUSjOzvcXkOp880hbNKmuU=";
   };
 
   postPatch =
@@ -100,7 +100,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
   env = {
     NO_GIT_VERSION = true;
-    USE_CUDA = cudaSupport;
+    USE_CUDA = if cudaSupport then "ON" else "OFF";
   };
 
   dontUseCmakeConfigure = true;
