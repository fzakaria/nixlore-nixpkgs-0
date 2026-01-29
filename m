From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kalker: 2.2.1 -> 2.2.2
Date: Thu, 29 Jan 2026 01:49:50 +0000
Message-ID: <484939.patch.742973e3d1bc@nixpkgs.nixlore.dev>
In-Reply-To: <484939@nixpkgs.nixlore.dev>
References: <484939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484939/commits/742973e3d1bcdd8253e577f802a404cf7d01dd5d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kalker/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ka/kalker/package.nix b/pkgs/by-name/ka/kalker/package.nix
index ffa6cd5cfc75..2dc00a693cb2 100644
--- a/pkgs/by-name/ka/kalker/package.nix
+++ b/pkgs/by-name/ka/kalker/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch,
   gmp,
   mpfr,
   libmpc,
@@ -10,27 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kalker";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "PaddiM8";
     repo = "kalker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fFeHL+Q1Y0J3rOgbFA952rjae/OQgHTznDI0Kya1KMQ=";
+    hash = "sha256-jpWGR69Xxiv8yjQ5I7TTxOS8Hotsyxt1Dr676zWjvAE=";
   };
 
   cargoHash = "sha256-LEP2ebthwtpPSRmJt0BW/T/lB6EE+tylyVv+PDt8UoQ=";
 
-  cargoPatches = [
-    # Fixes build issue by just running cargo update
-    # Can be removed on next release
-    (fetchpatch {
-      name = "bump_cargo_deps.patch";
-      url = "https://github.com/PaddiM8/kalker/commit/81bf66950a9dfeca4ab5fdd12774c93e40021eb1.patch";
-      hash = "sha256-XT8jXTMIMOFw8OieoQM7IkUqw3SDi1c9eE1cD15BI9I=";
-    })
-  ];
-
   buildInputs = [
     gmp
     mpfr
