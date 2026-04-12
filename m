From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] tectonic-unwrapped: fix a substantial upstream bug
Date: Sun, 12 Apr 2026 09:03:29 +0000
Message-ID: <509216.patch.8dfa4f62c4a5@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216/commits/8dfa4f62c4a520a6c052de52164b1adc35b8c949
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic-unwrapped/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 9fff6c7debb9..ffb55ef972de 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -10,6 +10,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   rustPlatform,
 
   # nativeBuildInputs
@@ -36,6 +37,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sha256 = "sha256-drQ8hCe5vJHewUTFJTfVOotFvuUX19dHQLu2nVIWKbQ=";
   };
 
+  patches = [
+    # Fixes a substantial MacOS arm64 bug, see:
+    # https://github.com/tectonic-typesetting/tectonic/pull/1346
+    (fetchpatch2 {
+      url = "https://github.com/tectonic-typesetting/tectonic/commit/5d95f47720e6518daa7164b097f207b772d565ac.patch";
+      hash = "sha256-GQPRwP9vljDIzs1uEBlnCdAGcvG/mLpw0WtM5wqobWg=";
+    })
+  ];
+
   cargoHash = "sha256-Hh2w8c/K+AXdX4p620fqVUttQPY33eVIAf0/VIFhHiY=";
 
   nativeBuildInputs = [
