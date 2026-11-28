From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jdupes: 1.31.1 -> 1.31.3
Date: Sat, 28 Nov 2026 00:17:06 +0000
Message-ID: <594401.patch.15157613d2b2@nixpkgs.nixlore.dev>
In-Reply-To: <594401@nixpkgs.nixlore.dev>
References: <594401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594401/commits/15157613d2b2eba7f85df6a24c1817666dbc63ed
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/jbruchon/jdupes/releases/tag/v1.31.2
https://codeberg.org/jbruchon/jdupes/releases/tag/v1.31.3
---
 pkgs/by-name/jd/jdupes/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/jd/jdupes/package.nix b/pkgs/by-name/jd/jdupes/package.nix
index 102dd142399a..35cf437e3389 100644
--- a/pkgs/by-name/jd/jdupes/package.nix
+++ b/pkgs/by-name/jd/jdupes/package.nix
@@ -2,33 +2,24 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  fetchpatch2,
   libjodycode,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jdupes";
-  version = "1.31.1";
+  version = "1.31.3";
 
   src = fetchFromCodeberg {
     owner = "jbruchon";
     repo = "jdupes";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-I1DtJokp43K9nZt73od4esK705nosIWEHLw4lydufbE=";
+    hash = "sha256-Vm+t1yFLYc77uSRa5N46UTUqT6mQ++4lGC1Z/wVa0jE=";
     # Unicode file names lead to different checksums on HFS+ vs. other
     # filesystems because of unicode normalisation. The testdir
     # directories have such files and will be removed.
     postFetch = "rm -r $out/testdir";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "use-stat-time-macros-for-compatibility-reasons.patch";
-      url = "https://codeberg.org/jbruchon/jdupes/commit/464f72c82f2ce81dd33bfb5381f1bcf148da4091.patch";
-      hash = "sha256-/B6iNAG3Fsmot5MGSBMs99QnAc/bFZJjPtnbiq21QZg=";
-    })
-  ];
-
   buildInputs = [ libjodycode ];
 
   dontConfigure = true;
