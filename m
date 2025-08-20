From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bchunk: add update script
Date: Wed, 20 Aug 2025 20:54:28 +0000
Message-ID: <435393.patch.2c76c4c21982@nixpkgs.nixlore.dev>
In-Reply-To: <435393@nixpkgs.nixlore.dev>
References: <435393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435393/commits/2c76c4c2198267572f896502bff860e3ae76dd96
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bchunk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bc/bchunk/package.nix b/pkgs/by-name/bc/bchunk/package.nix
index 9568f62898e7..a0a2451e96a5 100644
--- a/pkgs/by-name/bc/bchunk/package.nix
+++ b/pkgs/by-name/bc/bchunk/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dt $out/share/man/man1 bchunk.1
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "http://he.fi/bchunk/";
     description = "Program that converts CD images in BIN/CUE format into a set of ISO and CDR tracks";
