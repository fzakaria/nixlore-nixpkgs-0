From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hpipm: 0.1.3 -> 0.1.4
Date: Tue, 28 Jul 2026 09:46:36 +0000
Message-ID: <546606.patch.3048eafe520f@nixpkgs.nixlore.dev>
In-Reply-To: <546606@nixpkgs.nixlore.dev>
References: <546606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546606/commits/3048eafe520fe79172c68b22dde9a15ca6c20b85
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/giaf/hpipm/compare/0.1.3...0.1.4

Changelog: https://github.com/giaf/hpipm/blob/refs/tags/0.1.4/Changelog.txt
---
 pkgs/by-name/hp/hpipm/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hp/hpipm/package.nix b/pkgs/by-name/hp/hpipm/package.nix
index d818a4c05140..cce36789013a 100644
--- a/pkgs/by-name/hp/hpipm/package.nix
+++ b/pkgs/by-name/hp/hpipm/package.nix
@@ -9,14 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hpipm";
-  #version = "0.1.3";  not building, use master instead
-  version = "0.1.3-unstable-2025-07-25";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "giaf";
     repo = "hpipm";
-    rev = "00c2a084e059e2e1b79877f668e282d0c4282110";
-    hash = "sha256-Lg7po7xTs9jc8FiYFMbNFJooTjOpzBFiyd5f+TPMWQA=";
+    tag = finalAttrs.version;
+    hash = "sha256-URsO+QZwD+f5DgwWvknBNQGjDrhP0hUYJwynPQrg/BE=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -31,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [ "-DTARGET=GENERIC" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "High-performance interior-point-method QP and QCQP solvers";
     homepage = "https://github.com/giaf/hpipm";
