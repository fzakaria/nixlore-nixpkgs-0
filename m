From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/90] rdma-core: use the release tarball instead of pandoc
Date: Sat, 07 Nov 2026 22:42:17 +0000
Message-ID: <584726.patch.ae6c84b3c73d@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/ae6c84b3c73da4cf23e1d3027b4646e136ee6ee8
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike the git tree, the release tarball ships the rendered man pages.
Pandoc pulled the Haskell package set into every NixOS evaluation.
---
 pkgs/by-name/rd/rdma-core/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index c84bde644666..515dbc0992e2 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -1,12 +1,11 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   gitUpdater,
   cmake,
   pkg-config,
   docutils,
-  pandoc,
   libnl,
   udev,
   udevCheckHook,
@@ -19,11 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rdma-core";
   version = "65.0";
 
-  src = fetchFromGitHub {
-    owner = "linux-rdma";
-    repo = "rdma-core";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-cAaWVE6/JU8ezjx+XrxNI6Su6VKxb2Jxl29sxU/yepI=";
+  # Use release tarball instead of git sources (contains pre-built man pages and avoids Pandoc dependency)
+  src = fetchurl {
+    url = "https://github.com/linux-rdma/rdma-core/releases/download/v${finalAttrs.version}/rdma-core-${finalAttrs.version}.tar.gz";
+    hash = "sha256-jrk8FHQBRuBMKKwlh04Qa2HH06tmo20HCZ6TiYXvBoA=";
   };
 
   __structuredAttrs = true;
@@ -46,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withManPages [
     docutils
-    pandoc
   ];
 
   buildInputs = [
@@ -88,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru.updateScript = gitUpdater {
+    url = "https://github.com/linux-rdma/rdma-core.git";
     rev-prefix = "v";
   };
 
