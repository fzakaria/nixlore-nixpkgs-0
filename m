From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gputils: fix build with gcc15
Date: Wed, 06 May 2026 21:41:52 +0000
Message-ID: <517446.patch.402717367b6f@nixpkgs.nixlore.dev>
In-Reply-To: <517446@nixpkgs.nixlore.dev>
References: <517446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517446/commits/402717367b6f048f447476227b9899443ffd2d47
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gputils/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gp/gputils/package.nix b/pkgs/by-name/gp/gputils/package.nix
index bfd1a8059229..618504a3d837 100644
--- a/pkgs/by-name/gp/gputils/package.nix
+++ b/pkgs/by-name/gp/gputils/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-j7iCCzHXwffHdhQcyzxPBvQK+RXaY3QSjXUtHu463fI=";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "gputils";
+      version = "1.5.2";
+      debianRevision = "2";
+      patch = "01-use-stdbool.diff";
+      hash = "sha256-YuQqWWKC5cntaok1J7hZUv6NX/Xv1mI6+K3if3Owkzc=";
+    })
+  ];
+
   meta = {
     homepage = "https://gputils.sourceforge.io";
     description = "Collection of tools for the Microchip (TM) PIC microcontrollers. It includes gpasm, gplink, and gplib";
