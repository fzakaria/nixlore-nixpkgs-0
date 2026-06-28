From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codebase-memory-mcp: build web ui
Date: Sun, 28 Jun 2026 19:46:42 +0000
Message-ID: <536423.patch.1a0fe662869e@nixpkgs.nixlore.dev>
In-Reply-To: <536423@nixpkgs.nixlore.dev>
References: <536423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536423/commits/1a0fe662869eb17d3438430b468b3d20dca6d200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not need gnumake in nativeBuildInputs as it is included in stdenv.
---
 .../co/codebase-memory-mcp/package.nix        | 35 ++++++++++++++++---
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
index 5ccfeb9d1b8a..e27c09b5cd86 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/package.nix
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
-  stdenv,
+  bash,
   fetchFromGitHub,
-  gnumake,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  stdenv,
   zlib,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -20,9 +23,31 @@ stdenv.mkDerivation (finalAttrs: {
     ./remove-install-update.diff
   ];
 
-  nativeBuildInputs = [ gnumake ];
+  postPatch = ''
+    substituteInPlace Makefile.cbm \
+      --replace-fail "npm ci &&" ""
+
+    substituteInPlace scripts/embed-frontend.sh \
+      --replace-fail "/bin/bash" "${bash}/bin/bash"
+  '';
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+    hash = "sha256-feoZNsZfrPgoLdjlnnh3w3vTxR6AwPdUkPubaR93TAk=";
+  };
+
+  npmRoot = "graph-ui";
 
-  buildInputs = [ zlib ];
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  buildInputs = [
+    bash
+    zlib
+  ];
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -34,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   # scripts/build.sh verifies CC via `file`, which fails on Nix's compiler wrapper.
   # Call make directly — mirrors upstream flake.nix.
   makeFlags = [
-    "cbm"
+    "cbm-with-ui"
     "CFLAGS_EXTRA='-DCBM_VERSION=\"${finalAttrs.version}\"'"
   ];
 
