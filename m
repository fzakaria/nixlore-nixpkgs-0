From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdupes: fix Darwin build
Date: Fri, 08 May 2026 21:35:54 +0000
Message-ID: <518193.patch.98bd2571745f@nixpkgs.nixlore.dev>
In-Reply-To: <518193@nixpkgs.nixlore.dev>
References: <518193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518193/commits/98bd2571745fa2ba48149e2b0b09d38cf7f943f2
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdupes/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/jd/jdupes/package.nix b/pkgs/by-name/jd/jdupes/package.nix
index 767ba5ac7527..102dd142399a 100644
--- a/pkgs/by-name/jd/jdupes/package.nix
+++ b/pkgs/by-name/jd/jdupes/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  fetchpatch2,
   libjodycode,
 }:
 
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     postFetch = "rm -r $out/testdir";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "use-stat-time-macros-for-compatibility-reasons.patch";
+      url = "https://codeberg.org/jbruchon/jdupes/commit/464f72c82f2ce81dd33bfb5381f1bcf148da4091.patch";
+      hash = "sha256-/B6iNAG3Fsmot5MGSBMs99QnAc/bFZJjPtnbiq21QZg=";
+    })
+  ];
+
   buildInputs = [ libjodycode ];
 
   dontConfigure = true;
