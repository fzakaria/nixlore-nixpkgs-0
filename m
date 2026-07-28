From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blasfeo: 0.1.4.2 -> 0.1.4.3
Date: Tue, 28 Jul 2026 09:46:35 +0000
Message-ID: <546606.patch.8dd40962742a@nixpkgs.nixlore.dev>
In-Reply-To: <546606@nixpkgs.nixlore.dev>
References: <546606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546606/commits/8dd40962742aef1a40290fd80514fdc4c7438aec
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/giaf/blasfeo/compare/0.1.4.2...0.1.4.3

Changelog: https://github.com/giaf/blasfeo/blob/0.1.4.3/Changelog.txt
---
 pkgs/by-name/bl/blasfeo/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bl/blasfeo/package.nix b/pkgs/by-name/bl/blasfeo/package.nix
index b754e844dea9..343b463254ac 100644
--- a/pkgs/by-name/bl/blasfeo/package.nix
+++ b/pkgs/by-name/bl/blasfeo/package.nix
@@ -1,7 +1,6 @@
 {
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   stdenv,
   withTarget ? "GENERIC",
@@ -9,27 +8,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blasfeo";
-  version = "0.1.4.2";
+  version = "0.1.4.3";
 
   src = fetchFromGitHub {
     owner = "giaf";
     repo = "blasfeo";
     tag = finalAttrs.version;
-    hash = "sha256-p1pxqJ38h6RKXMg1t+2RHlfmRKPuM18pbUarUx/w9lw=";
+    hash = "sha256-+hdS/HGw49pSKOOL4jzAhScVGIFTsEqYwXSpQi3GBm0=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "blasfeo-fix-cmake-4.patch";
-      url = "https://github.com/giaf/blasfeo/commit/75078e2b6153d1c8bc5329e83a82d4d4d3eefd76.patch";
-      hash = "sha256-bH5xUKAjNFCO9rRc655BcMiUesNFFln+iEPC5JHcQAU=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [ "-DTARGET=${withTarget}" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Basic linear algebra subroutines for embedded optimization";
     homepage = "https://github.com/giaf/blasfeo";
