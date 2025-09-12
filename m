From: =?utf-8?q?Emilio_L=C3=B3pez?= <emilio.lopez@trailofbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echidna: 2.2.6 -> 2.2.7
Date: Fri, 12 Sep 2025 01:10:39 +0000
Message-ID: <442246.patch.315801a9c53c@nixpkgs.nixlore.dev>
In-Reply-To: <442246@nixpkgs.nixlore.dev>
References: <442246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442246/commits/315801a9c53c0dd0c3161533de1cf0a3dcf8a5ad
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/echidna/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
index 9d551e510535..1a6376cba4a5 100644
--- a/pkgs/by-name/ec/echidna/package.nix
+++ b/pkgs/by-name/ec/echidna/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   makeWrapper,
   haskellPackages,
+  fetchpatch,
   fetchFromGitHub,
   # dependencies
   slither-analyzer,
@@ -10,17 +11,26 @@
 
 haskellPackages.mkDerivation rec {
   pname = "echidna";
-  version = "2.2.6";
+  version = "2.2.7";
 
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "echidna";
     tag = "v${version}";
-    sha256 = "sha256-5nzis7MXOqs0bhx2jrEexjZYZI2qY6D0D7AWO+SPs+A=";
+    sha256 = "sha256-rDtxyUpWfdMvS5BY1y8nydkQk/eCdmtjCqGJ+I4vy0I=";
   };
 
   isExecutable = true;
 
+  patches = [
+    # Fix build with GHC 9.10
+    # https://github.com/crytic/echidna/pull/1446
+    (fetchpatch {
+      url = "https://github.com/crytic/echidna/commit/1b498bdb8c86d8297aa34de8f48b6dce2f4dd84d.patch";
+      hash = "sha256-JeKPv2Q2gIt1XpI81XPFu80/x8QcOI4k1QN/mTf+bqk=";
+    })
+  ];
+
   buildTools = with haskellPackages; [
     hpack
   ];
