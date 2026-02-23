From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lobster: 2025.3 -> 2026.1
Date: Mon, 23 Feb 2026 14:02:14 +0000
Message-ID: <493333.patch.99cb0c92e443@nixpkgs.nixlore.dev>
In-Reply-To: <493333@nixpkgs.nixlore.dev>
References: <493333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493333/commits/99cb0c92e4432218d4a086b72813434793db6a56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-2259 / https://github.com/NixOS/nixpkgs/issues/489348
* CVE-2026-2258 / https://github.com/NixOS/nixpkgs/issues/489346

Changes:
https://github.com/aardappel/lobster/compare/v2025.3...v2026.1
(cherry picked from commit 18cc6be0fc2b70695f9a92d782be1e823cf15a1c)
---
 pkgs/by-name/lo/lobster/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lo/lobster/package.nix b/pkgs/by-name/lo/lobster/package.nix
index 929fd261d3a8..4e2796adf8d9 100644
--- a/pkgs/by-name/lo/lobster/package.nix
+++ b/pkgs/by-name/lo/lobster/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   callPackage,
 
@@ -14,23 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lobster";
-  version = "2025.3";
+  version = "2026.1";
 
   src = fetchFromGitHub {
     owner = "aardappel";
     repo = "lobster";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-YGtjoRBGOqkcHaiZNPVFOoeLitJTG/M0I08EPZVCfj0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kN4KYd0wTHqF3J4wFGHLmHifkxsb6J+Ex7gGRGnFiGk=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "cmake-fix.patch";
-      url = "https://github.com/aardappel/lobster/commit/a5f46ed65cad43ea70c8a6af5ea2fd5a018c8941.patch?full_index=1";
-      hash = "sha256-91pmoTPLD2Fo2SuCKngdRxXFUty5lOyA4oX8zaJ0ON0=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libGL
