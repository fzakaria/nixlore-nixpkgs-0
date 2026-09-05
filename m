From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] check: add validatePkgConfig
Date: Sat, 05 Sep 2026 11:06:31 +0000
Message-ID: <560163.patch.f4f14cf8573b@nixpkgs.nixlore.dev>
In-Reply-To: <560163@nixpkgs.nixlore.dev>
References: <560163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560163/commits/f4f14cf8573bbbae7f172072cec69969ee5595df
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/check/package.nix b/pkgs/by-name/ch/check/package.nix
index 61697e214154..1123673eb1cf 100644
--- a/pkgs/by-name/ch/check/package.nix
+++ b/pkgs/by-name/ch/check/package.nix
@@ -2,6 +2,7 @@
   fetchurl,
   lib,
   stdenv,
+  validatePkgConfig,
   testers,
 }:
 
@@ -14,13 +15,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qN5OC6z7TXbdHGGN7SY1I7U7hdkqFG2INesaUpMvogo=";
   };
 
+  nativeBuildInputs = [
+    validatePkgConfig
+  ];
+
+  strictDeps = true;
+
   # fortify breaks the libcompat vsnprintf implementation
   hardeningDisable = lib.optionals (
     stdenv.hostPlatform.isMusl && (stdenv.hostPlatform != stdenv.buildPlatform)
   ) [ "fortify" ];
 
-  strictDeps = true;
-
   # Test can randomly fail: https://hydra.nixos.org/build/7243912
   doCheck = false;
 
