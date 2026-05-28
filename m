From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotspot: 1.5.1 -> 1.6.0
Date: Thu, 28 May 2026 19:59:43 +0000
Message-ID: <525329.patch.0507b488d725@nixpkgs.nixlore.dev>
In-Reply-To: <525329@nixpkgs.nixlore.dev>
References: <525329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525329/commits/0507b488d7255e42ab2977f53ab70d3c73f19d65
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hotspot/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ho/hotspot/package.nix b/pkgs/by-name/ho/hotspot/package.nix
index 7deeee3fb609..a03208a3e9f8 100644
--- a/pkgs/by-name/ho/hotspot/package.nix
+++ b/pkgs/by-name/ho/hotspot/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hotspot";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "KDAB";
     repo = "hotspot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O2wp19scyHIwIY2AzKmPmorGXDH249/OhSg+KtzOYhI=";
+    hash = "sha256-JIcPu9luVivlCmZQulTXfxwnxCvE2YSp7FFUkldktxg=";
     fetchSubmodules = true;
   };
 
@@ -36,14 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
-  patches = [
-    # Fix build issue with Qt 6.9, can be removed in next release
-    (fetchpatch {
-      url = "https://github.com/KDAB/hotspot/pull/694/commits/5ef04c1dd60846b0d1746132e7e63289ee25f259.patch";
-      hash = "sha256-WYMM1/CY05fztSiRNZQ2Q16n5erjY+AE6gSQgSlb3HA=";
-    })
-  ];
-
   cmakeFlags = [ (lib.strings.cmakeBool "QT6_BUILD" true) ];
 
   buildInputs = [
