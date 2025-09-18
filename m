From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyq: 10.0.0 -> 11.0.0
Date: Thu, 18 Sep 2025 22:02:23 +0000
Message-ID: <444143.patch.7f6f5b0c4338@nixpkgs.nixlore.dev>
In-Reply-To: <444143@nixpkgs.nixlore.dev>
References: <444143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444143/commits/7f6f5b0c4338cd67e8c2f944aa55bca007ae56fa
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hluk/CopyQ/releases/tag/v11.0.0
---
 pkgs/applications/misc/copyq/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
index 9a3037be3be3..b6d0aea35080 100644
--- a/pkgs/applications/misc/copyq/default.nix
+++ b/pkgs/applications/misc/copyq/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   ninja,
   qtbase,
@@ -20,13 +19,13 @@
 
 stdenv.mkDerivation (rec {
   pname = "CopyQ";
-  version = "10.0.0";
+  version = "11.0.0";
 
   src = fetchFromGitHub {
     owner = "hluk";
     repo = "CopyQ";
     rev = "v${version}";
-    hash = "sha256-lH3WJ6cK2eCnmcLVLnYUypABj73UZjGqqDPp92QE+V4=";
+    hash = "sha256-/t+8YsqeX0tlxwQDDNTalttCDIgGhpLbzYe3UqY04xM=";
   };
 
   nativeBuildInputs = [
@@ -51,15 +50,6 @@ stdenv.mkDerivation (rec {
     kdePackages.knotifications
   ];
 
-  patches = [
-    (fetchpatch {
-      # Can be removed after next release
-      name = "fix-qchar-construction-for-qt-6.9.patch";
-      url = "https://github.com/hluk/CopyQ/commit/f08c0d46a239362c5d3525ef9c3ba943bb00f734.patch";
-      hash = "sha256-dsDIUVJHFFqzZ3tFOcYdwol/tm4viHM0CRs6wYfVKbQ=";
-    })
-  ];
-
   cmakeFlags = [
     (lib.cmakeBool "WITH_QT6" true)
   ];
