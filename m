From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/82] orcania: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:21 +0000
Message-ID: <557451.patch.137f6183e14f@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/137f6183e14f6b2f47edb32a53c269605d2bee0a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://hydra.nixos.org/build/344174427
---
 pkgs/by-name/or/orcania/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/or/orcania/package.nix b/pkgs/by-name/or/orcania/package.nix
index e034e574341f..be2bc176a70b 100644
--- a/pkgs/by-name/or/orcania/package.nix
+++ b/pkgs/by-name/or/orcania/package.nix
@@ -5,6 +5,7 @@
   cmake,
   check,
   subunit,
+  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "orcania";
@@ -17,6 +18,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-Cz3IE5UrfoWjMxQ/+iR1bLsYxf5DVN+7aJqLBcPjduA=";
   };
 
+  patches = [
+    # fix build w/ glibc-2.44
+    (fetchpatch {
+      url = "https://github.com/babelouest/orcania/commit/ee2f45b5da8b7fb2c747419c17880ccdca14521d.patch";
+      hash = "sha256-BNGL2Q5STrrAO8/OKMS4S5GqlikGnvg4hgBwKTMulgU=";
+    })
+    (fetchpatch {
+      url = "https://github.com/babelouest/orcania/commit/f261393b4dd1b4f50aca389916407e0dfa5f2e55.patch";
+      hash = "sha256-KyRedPj5gBFPZmefmjLL49OY8eJNmMyd5jsFsQByTUE=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   nativeCheckInputs = [
