From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codebase-memory-mcp: add some new lines for clarity
Date: Sun, 28 Jun 2026 16:02:02 +0000
Message-ID: <536349.patch.24eb722bb344@nixpkgs.nixlore.dev>
In-Reply-To: <536349@nixpkgs.nixlore.dev>
References: <536349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536349/commits/24eb722bb344774178c79a21aed4cef0c85c747c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebase-memory-mcp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
index c2ed67df3256..84f8362ced0d 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/package.nix
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -14,10 +14,14 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     hash = "sha256-H0l8H2JhPT1Rs0p+CJC1a1qYtnZNgLGe6n7PmM+WvE4=";
   };
+
   nativeBuildInputs = [ gnumake ];
+
   buildInputs = [ zlib ];
+
   strictDeps = true;
   __structuredAttrs = true;
+
   # scripts/build.sh verifies CC via `file`, which fails on Nix's compiler wrapper.
   # Call make directly — mirrors upstream flake.nix.
   buildPhase = ''
@@ -25,11 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     make -j$NIX_BUILD_CORES -f Makefile.cbm cbm CFLAGS_EXTRA='-DCBM_VERSION=\"${finalAttrs.version}\"'
     runHook postBuild
   '';
+
   installPhase = ''
     runHook preInstall
     install -Dm755 build/c/codebase-memory-mcp $out/bin/codebase-memory-mcp
     runHook postInstall
   '';
+
   meta = {
     homepage = "https://github.com/DeusData/codebase-memory-mcp";
     description = "High-performance C11 MCP server that indexes codebases into a persistent knowledge graph";
