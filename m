From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microbin: 2.0.4 -> 2.1.4
Date: Mon, 10 Aug 2026 16:37:07 +0000
Message-ID: <551188.patch.6eacdbbf0803@nixpkgs.nixlore.dev>
In-Reply-To: <551188@nixpkgs.nixlore.dev>
References: <551188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551188/commits/6eacdbbf0803ca8bbdb073590d3ee2ca795523f5
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microbin/package.nix | 50 +++-------------------------
 1 file changed, 5 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/mi/microbin/package.nix b/pkgs/by-name/mi/microbin/package.nix
index 420b2973f629..faa5e1b1f4c1 100644
--- a/pkgs/by-name/mi/microbin/package.nix
+++ b/pkgs/by-name/mi/microbin/package.nix
@@ -1,67 +1,27 @@
 {
   fetchFromGitHub,
-  fetchpatch,
   lib,
   oniguruma,
   openssl,
   pkg-config,
   rustPlatform,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "microbin";
-  version = "2.0.4";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "szabodanika";
     repo = "microbin";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fsRpqSYDsuV0M6Xar2GVoyTgCPT39dcKJ6eW4YXCkQ0=";
+    hash = "sha256-ipSMiUJgbZ0kijGs7Ok8bRTGdFzygIPEY6ZuJ/eRb9s=";
   };
 
-  cargoHash = "sha256-cQyb9KpmdJ2DB395Ce24JX8YcMLQn3fmeYZUo72L38s=";
+  cargoHash = "sha256-vvSQfXu67RNBXzfDIE2rcfUOcAfTACaVRvSBBITJ9gY=";
 
-  patches = [
-    # Prefix some URLs with args.public_path_as_str() by PeterUpfold
-    # https://github.com/szabodanika/microbin/pull/194
-    # MicroBin returns wrong URLs on deployments with non-root URLs.
-    (fetchpatch {
-      name = "0001-fixup-explicit-urls.patch";
-      url = "https://github.com/szabodanika/microbin/compare/b8a0c5490d681550d982ad02d67a1aaa0897f503..df062134cbaf3fd0ebcb67af8453a4c66844cd13.patch";
-      hash = "sha256-h13FBuzu2O4AwdhRHF5EX5LaKyPeWJAcaV6SGTaYzTg=";
-    })
-
-    # Minor fixups by LuK1337
-    # https://github.com/szabodanika/microbin/pull/211
-    # Fixup styling, password protected and private pastas.
-    (fetchpatch {
-      name = "0002-minor-fixups.patch";
-      url = "https://github.com/szabodanika/microbin/compare/b8a0c5490d681550d982ad02d67a1aaa0897f503..3b0c025e9b6dc1ca69269541940bdb53032a048a.patch";
-      hash = "sha256-cZB/jx5d6F+C4xOn49TQ1at/Z4ov26efo9PTtWEdCHw=";
-    })
-
-    # Fix MICROBIN_ETERNAL_PASTA by SouthFox-D
-    # https://github.com/szabodanika/microbin/pull/215
-    # MICROBIN_ETERNAL_PASTA config doesn't work without this.
-    (fetchpatch {
-      name = "0003-fix-microbin-eternal-pasta.patch";
-      url = "https://github.com/szabodanika/microbin/compare/b8a0c5490d681550d982ad02d67a1aaa0897f503..c7c846c64344b8d51500aa9a4b2e9a92de8d09d8.patch";
-      hash = "sha256-gCio73Jt0F7YCFtQxtf6pPBDLNcyOAcfSsiyjLFzEzY=";
-    })
-
-    # Fix raw pastes returning 404 by GizmoTjaz
-    # https://github.com/szabodanika/microbin/pull/218
-    # Existing pastas return code 404 even when they exist.
-    (fetchpatch {
-      name = "0004-fix-raw-pastas-returning-404.patch";
-      url = "https://github.com/szabodanika/microbin/compare/b8a0c5490d681550d982ad02d67a1aaa0897f503..e789901520824d4bf610d28923097affe85ead7d.patch";
-      hash = "sha256-R47ozwu/FD1kCu5nx4Gf1cOFeLVFdS67K8RNDygwoZM=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     oniguruma
