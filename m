From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nanosvg-fltk: fix to nixpkgs standards
Date: Sun, 01 Nov 2026 15:21:27 +0000
Message-ID: <581801.patch.a4c779096c40@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/a4c779096c4058010fdf0f34664a92c16a300b36
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct version to 2022-12-22, since that matches the upstream tag name
and starts with a digitper Nixpkgs' version string requirements, unlike
unstable-2022-12-22.

Set structuredAttrs and strictDeps to match requirements for new
packages.
---
 pkgs/by-name/na/nanosvg-fltk/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/nanosvg-fltk/package.nix b/pkgs/by-name/na/nanosvg-fltk/package.nix
index 4de55356b8f2..a9227a2eade6 100644
--- a/pkgs/by-name/na/nanosvg-fltk/package.nix
+++ b/pkgs/by-name/na/nanosvg-fltk/package.nix
@@ -4,14 +4,17 @@
   fetchFromGitHub,
   cmake,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nanosvg-fltk";
-  version = "unstable-2022-12-22";
+  version = "2022-12-22";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fltk";
     repo = "nanosvg";
-    rev = "abcd277ea45e9098bed752cf9c6875b533c0892f";
+    tag = "fltk_${finalAttrs.version}";
     hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
   };
 
@@ -22,4 +25,4 @@ stdenv.mkDerivation {
     homepage = "https://github.com/fltk/nanosvg";
     license = lib.licenses.zlib;
   };
-}
+})
