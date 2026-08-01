From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocsinventory-agent: 2.10.4 -> 2.10.5
Date: Sat, 01 Aug 2026 20:43:47 +0000
Message-ID: <548198.patch.63bd96e3da70@nixpkgs.nixlore.dev>
In-Reply-To: <548198@nixpkgs.nixlore.dev>
References: <548198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548198/commits/63bd96e3da70a1bf3102e67085d100bf16660859
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OCSInventory-NG/UnixAgent/releases/tag/v2.10.5
Diff: https://github.com/OCSInventory-NG/UnixAgent/compare/v2.10.4...v2.10.5
Signed-off-by: Anthony Roussel <anthony@roussel.dev>
---
 pkgs/by-name/oc/ocsinventory-agent/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/oc/ocsinventory-agent/package.nix b/pkgs/by-name/oc/ocsinventory-agent/package.nix
index f9c5bc2f1144..324aa5a009c0 100644
--- a/pkgs/by-name/oc/ocsinventory-agent/package.nix
+++ b/pkgs/by-name/oc/ocsinventory-agent/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   perlPackages,
   fetchFromGitHub,
-  fetchpatch,
   makeWrapper,
   coreutils,
   dmidecode,
@@ -24,24 +23,15 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "ocsinventory-agent";
-  version = "2.10.4";
+  version = "2.10.5";
 
   src = fetchFromGitHub {
     owner = "OCSInventory-NG";
     repo = "UnixAgent";
     tag = "v${version}";
-    hash = "sha256-MKUYf3k47lHc9dTGo1wYd7r4GrX98dU+04mF0Jm5e9U=";
+    hash = "sha256-BIR93ABiE3wzuw9Q0fZMm7ClKyDmsxE+UcPTYd6P7No=";
   };
 
-  patches = [
-    # Fix Getopt-Long warnings
-    # See https://github.com/OCSInventory-NG/UnixAgent/pull/490
-    (fetchpatch {
-      url = "https://github.com/OCSInventory-NG/UnixAgent/commit/c4899cef6b797df471ddf41c427970de47302f80.patch";
-      hash = "sha256-HxcWb9jmHiL0r6VWlsvmKUuybnM9W5471FLBBe3Zrfs=";
-    })
-  ];
-
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs =
