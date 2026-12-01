From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superlu_dist: 9.2.0 -> 9.3.1
Date: Tue, 01 Dec 2026 04:20:08 +0000
Message-ID: <595936.patch.be465062e0ad@nixpkgs.nixlore.dev>
In-Reply-To: <595936@nixpkgs.nixlore.dev>
References: <595936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595936/commits/be465062e0ad88a8ae968f3ac8a1833dbb96943a
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/xiaoyeli/superlu_dist/releases/tag/v9.3.1

Upstream no longer passes `-oversubscribe` to mpiexec in the tests
(https://github.com/xiaoyeli/superlu_dist/issues/208), so the postPatch
workaround is dropped.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/su/superlu_dist/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index c300133a5157..4c713530660a 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlu_dist";
-  version = "9.2.0";
+  version = "9.3.1";
 
   __structuredAttrs = true;
 
@@ -34,16 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # Remove non‐free files.
     postFetch = "rm $out/SRC/prec-independent/mc64ad_dist.c";
-    hash = "sha256-i/Gg+9oMNNRlviwXUSRkWNaLRZLPWZRtA1fGYqh2X0k=";
+    hash = "sha256-YkPVgREiHjbdZrys1Fh0P4Gq7mE1Ca71XfP7o6R89wE=";
   };
 
-  # --oversubscribe unrecognized by mpich
-  # see https://github.com/xiaoyeli/superlu_dist/issues/208
-  postPatch = ''
-    substituteInPlace TEST/CMakeLists.txt \
-      --replace-fail "-oversubscribe" ""
-  '';
-
   patches = [
     ./mc64ad_dist-stub.patch
   ];
