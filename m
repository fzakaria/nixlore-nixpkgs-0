From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] loki-tool: fix cross compile
Date: Fri, 11 Sep 2026 18:46:26 +0000
Message-ID: <562365.patch.1234e8b51484@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/1234e8b51484719ded71f761d8141cd80af328db
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/lo/loki-tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/loki-tool/package.nix b/pkgs/by-name/lo/loki-tool/package.nix
index 2d66138e1d2d..657f5b79f5bd 100644
--- a/pkgs/by-name/lo/loki-tool/package.nix
+++ b/pkgs/by-name/lo/loki-tool/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   # Default build target tries to compile binary for Android
   buildPhase = ''
     runHook preBuild
-    make CC=cc loki_tool
+    make CC=${stdenv.cc.targetPrefix}cc loki_tool
     runHook postBuild
   '';
 
