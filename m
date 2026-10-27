From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnulib: remove python3 dependency
Date: Tue, 27 Oct 2026 13:54:52 +0000
Message-ID: <579661.patch.2167674a4659@nixpkgs.nixlore.dev>
In-Reply-To: <579661@nixpkgs.nixlore.dev>
References: <579661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579661/commits/2167674a4659fd821ff87de8daeab1173e0ac2ee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnulib/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnulib/package.nix b/pkgs/by-name/gn/gnulib/package.nix
index 56effb7fb204..b6b4756fdd0e 100644
--- a/pkgs/by-name/gn/gnulib/package.nix
+++ b/pkgs/by-name/gn/gnulib/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchgit,
-  python3,
   perl,
 }:
 
@@ -17,13 +16,13 @@ stdenv.mkDerivation {
   };
 
   postPatch = ''
+    patchShebangs gnulib-tool
     patchShebangs gnulib-tool.py
+
     substituteInPlace build-aux/{prefix-gnulib-mk,useless-if-before-free,update-copyright,gitlog-to-changelog,announce-gen} \
-    --replace-fail 'exec perl' 'exec ${lib.getExe perl}'
+      --replace-fail 'exec perl' 'exec ${lib.getExe perl}'
   '';
 
-  buildInputs = [ python3 ];
-
   strictDeps = true;
 
   installPhase = ''
