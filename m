From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lobster: 2025.3 -> 2026.1
Date: Thu, 19 Feb 2026 11:04:03 +0000
Message-ID: <492060.patch.18cc6be0fc2b@nixpkgs.nixlore.dev>
In-Reply-To: <492060@nixpkgs.nixlore.dev>
References: <492060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492060/commits/18cc6be0fc2b70695f9a92d782be1e823cf15a1c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-2259 / https://github.com/NixOS/nixpkgs/issues/489348
* CVE-2026-2258 / https://github.com/NixOS/nixpkgs/issues/489346

Changes:
https://github.com/aardappel/lobster/compare/v2025.3...v2026.1
---
 pkgs/by-name/lo/lobster/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lo/lobster/package.nix b/pkgs/by-name/lo/lobster/package.nix
index 9336e9a24af8..a5c9b4dd9a2e 100644
--- a/pkgs/by-name/lo/lobster/package.nix
+++ b/pkgs/by-name/lo/lobster/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   callPackage,
 
@@ -15,23 +14,15 @@
 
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
