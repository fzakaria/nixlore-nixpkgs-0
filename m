From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codebase-memory-mcp: use makeFlags and makefile
Date: Sun, 28 Jun 2026 16:02:03 +0000
Message-ID: <536349.patch.bee17a8c3098@nixpkgs.nixlore.dev>
In-Reply-To: <536349@nixpkgs.nixlore.dev>
References: <536349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536349/commits/bee17a8c30986ada0d3640875f730106ef900f1f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebase-memory-mcp/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codebase-memory-mcp/package.nix b/pkgs/by-name/co/codebase-memory-mcp/package.nix
index 84f8362ced0d..702932bfc286 100644
--- a/pkgs/by-name/co/codebase-memory-mcp/package.nix
+++ b/pkgs/by-name/co/codebase-memory-mcp/package.nix
@@ -22,13 +22,14 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  makefile = "Makefile.cbm";
+
   # scripts/build.sh verifies CC via `file`, which fails on Nix's compiler wrapper.
   # Call make directly — mirrors upstream flake.nix.
-  buildPhase = ''
-    runHook preBuild
-    make -j$NIX_BUILD_CORES -f Makefile.cbm cbm CFLAGS_EXTRA='-DCBM_VERSION=\"${finalAttrs.version}\"'
-    runHook postBuild
-  '';
+  makeFlags = [
+    "cbm"
+    "CFLAGS_EXTRA='-DCBM_VERSION=\"${finalAttrs.version}\"'"
+  ];
 
   installPhase = ''
     runHook preInstall
