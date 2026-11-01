From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nanosvg-fltk: add update script
Date: Sun, 01 Nov 2026 15:21:35 +0000
Message-ID: <581801.patch.2ff4490ef578@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/2ff4490ef578fa19cc15995494c9409ab7f6e20c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanosvg-fltk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/nanosvg-fltk/package.nix b/pkgs/by-name/na/nanosvg-fltk/package.nix
index a9227a2eade6..7950a1d599ca 100644
--- a/pkgs/by-name/na/nanosvg-fltk/package.nix
+++ b/pkgs/by-name/na/nanosvg-fltk/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanosvg-fltk";
@@ -20,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple stupid SVG parser";
     homepage = "https://github.com/fltk/nanosvg";
