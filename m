From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] mftrace: make tlDeps a function
Date: Sun, 24 May 2026 16:33:26 +0000
Message-ID: <523671.patch.1b741c8b228b@nixpkgs.nixlore.dev>
In-Reply-To: <523671@nixpkgs.nixlore.dev>
References: <523671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523671/commits/1b741c8b228bd27518bd8c91430317b5874b8789
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 089f87d34b8a8c17a5c0a475f6f12ad63e61ccb9)
---
 pkgs/by-name/mf/mftrace/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mf/mftrace/package.nix b/pkgs/by-name/mf/mftrace/package.nix
index 98aafdba2ee4..9405cab06b32 100644
--- a/pkgs/by-name/mf/mftrace/package.nix
+++ b/pkgs/by-name/mf/mftrace/package.nix
@@ -7,7 +7,6 @@
   python3,
   fontforge,
   potrace,
-  texlive,
   fetchpatch2,
 }:
 
@@ -59,12 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/mftrace --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
   '';
 
-  # experimental texlive.combine support
-  # (note that only the bin/ folder will be combined into texlive)
-  passthru.tlDeps = with texlive; [
-    kpathsea
-    t1utils
-    metafont
+  # for use with texlive.withPackages
+  passthru.tlDeps = ps: [
+    ps.kpathsea
+    ps.t1utils
+    ps.metafont
   ];
 
   meta = {
