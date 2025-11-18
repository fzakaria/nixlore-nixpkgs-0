From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bfscripts: unstable-2025-06-27 -> 3.9.7-1-unstable-2025-11-18
Date: Tue, 18 Nov 2025 20:29:03 +0000
Message-ID: <462998.patch.8a18d36cfba4@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998/commits/8a18d36cfba4849b765891b645b6b4c2e8982b98
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mellanox/bfscripts/compare/ed8ede79fa002a2d83719a1bef6fbe0f7dcf37a4...1bc9bdfc3196da25b5565f473e95d27ddecfbc9d
---
 pkgs/by-name/bf/bfscripts/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bf/bfscripts/package.nix b/pkgs/by-name/bf/bfscripts/package.nix
index 669de3c9015f..492cfec6cfb0 100644
--- a/pkgs/by-name/bf/bfscripts/package.nix
+++ b/pkgs/by-name/bf/bfscripts/package.nix
@@ -5,6 +5,7 @@
   python3,
   rpm,
   stdenv,
+  nix-update-script,
 }:
 
 let
@@ -38,13 +39,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "bfscripts";
-  version = "unstable-2025-06-27";
+  version = "3.9.7-1-unstable-2025-11-18";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = "bfscripts";
-    rev = "ed8ede79fa002a2d83719a1bef6fbe0f7dcf37a4";
-    hash = "sha256-x+hpH6D5HTl39zD0vYj6wRFw881M4AcfM+ePcgXMst8=";
+    rev = "1bc9bdfc3196da25b5565f473e95d27ddecfbc9d";
+    hash = "sha256-db2jnPtYbSCwa8pwuu6z4Cho/TgVZvgPJaPnqcsmdSQ=";
   };
 
   buildInputs = [
@@ -60,6 +61,10 @@ stdenv.mkDerivation {
     ${lib.concatStringsSep "\n" (map (b: "install -D ${b} $out/bin/${b}") binaries)}
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Collection of scripts used for BlueField SoC system management";
     homepage = "https://github.com/Mellanox/bfscripts";
