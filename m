From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] musescore: fix 2 separate compilation issues
Date: Thu, 23 Oct 2025 13:57:40 +0000
Message-ID: <454915.patch.7c695d271260@nixpkgs.nixlore.dev>
In-Reply-To: <454915@nixpkgs.nixlore.dev>
References: <454915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454915/commits/7c695d271260addb332ff38e4769280b9ef1f967
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes https://github.com/NixOS/nixpkgs/issues/454746
- Closes https://github.com/NixOS/nixpkgs/pull/454758
---
 pkgs/by-name/mu/musescore/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 05adb2aa0ad5..dcf7328050fe 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   wrapGAppsHook3,
   pkg-config,
@@ -36,6 +37,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3VpptHR9dt8lJeFhFygnPiP0XRf4R29SASC8AicLU5E=";
   };
 
+  patches = [
+    # https://github.com/musescore/MuseScore/pull/30422
+    (fetchpatch {
+      url = "https://github.com/musescore/MuseScore/commit/bda5eac091bca1db15fbe9546b2d71b7e8a126c8.patch";
+      hash = "sha256-MTSFxmwBWaOXipeUqIFKP4Oek087oqW2MQvltV9vAgA=";
+    })
+    # https://github.com/musescore/MuseScore/pull/30691
+    (fetchpatch {
+      url = "https://github.com/musescore/MuseScore/commit/840f8b7ded19cdc5d2dc78d32e396494aaf8c4c0.patch";
+      hash = "sha256-MfHLFQbgvgNTd5G3mxCMlS7bF8LrNWMLZUQ+A21l/RM=";
+    })
+  ];
+
   cmakeFlags = [
     "-DMUSE_APP_BUILD_MODE=release"
     # Disable the build and usage of the `/bin/crashpad_handler` utility - it's
