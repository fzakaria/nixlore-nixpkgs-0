From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] btdu: fix build with ldc 1.43.0
Date: Thu, 19 Nov 2026 10:35:24 +0000
Message-ID: <590330.patch.8132afd3bbe5@nixpkgs.nixlore.dev>
In-Reply-To: <590330@nixpkgs.nixlore.dev>
References: <590330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590330/commits/8132afd3bbe5b43a419c6e7f4b226c1ea373b765
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btdu/dub-lock.json | 12 ++++++------
 pkgs/by-name/bt/btdu/package.nix   | 10 ++++++++++
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bt/btdu/dub-lock.json b/pkgs/by-name/bt/btdu/dub-lock.json
index 97205ebc8290..35780f84c460 100644
--- a/pkgs/by-name/bt/btdu/dub-lock.json
+++ b/pkgs/by-name/bt/btdu/dub-lock.json
@@ -1,20 +1,20 @@
 {
   "dependencies": {
     "ae": {
-      "version": "0.0.3701",
-      "sha256": "0vf458cvr8mmvjr87g2i6yhn7yyz1cg4lbixf62b9qnszd88j2q2"
+      "version": "0.0.3928",
+      "sha256": "0zxwdyrcp9xh71w8wijp20vrgn8z6pxb4ndd0y68kn1v40flrjbh"
     },
     "btrfs": {
       "version": "0.0.21",
       "sha256": "0j7ksngwn8kilbql6p7hh5jvmrxqsr7pniw2n1qlrwdsms6qv72m"
     },
-    "ncurses": {
-      "version": "1.0.0",
-      "sha256": "0ivl88vp2dy9rpv6x3f9jlyqa7aps2x1kkyx80w2d4vcs31pzmb2"
-    },
     "emsi_containers": {
       "version": "0.9.0",
       "sha256": "1viz1fjh6jhfvl0d25bb1q7aclm1hrs0d7hhcx1d9c0gg5k6lcpm"
+    },
+    "ncurses": {
+      "version": "1.0.0",
+      "sha256": "0ivl88vp2dy9rpv6x3f9jlyqa7aps2x1kkyx80w2d4vcs31pzmb2"
     }
   }
 }
diff --git a/pkgs/by-name/bt/btdu/package.nix b/pkgs/by-name/bt/btdu/package.nix
index 38e0458495f7..1ded53a445db 100644
--- a/pkgs/by-name/bt/btdu/package.nix
+++ b/pkgs/by-name/bt/btdu/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildDubPackage,
   fetchFromGitHub,
+  fetchpatch,
   ncurses,
   zlib,
 }:
@@ -17,6 +18,15 @@ buildDubPackage rec {
     hash = "sha256-ZZaBaDKfW52w2YWj34gXFruWNBNqjLUFsPCHmrCKT7I=";
   };
 
+  patches = [
+    # fixes build with ldc 1.43
+    (fetchpatch {
+      name = "bump-ae.patch";
+      url = "https://github.com/CyberShadow/btdu/commit/882b602b0243e36c9522ec282ce33a0c8b0b1c6a.patch";
+      hash = "sha256-ZPmOM6+3A+x11ZQb732FyPFcg20PhMJhkYo+hwXz2rQ=";
+    })
+  ];
+
   dubLock = ./dub-lock.json;
 
   buildInputs = [
