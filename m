From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librsvg: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 19:58:41 +0000
Message-ID: <593804.patch.eae9a30e9c2c@nixpkgs.nixlore.dev>
In-Reply-To: <593804@nixpkgs.nixlore.dev>
References: <593804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593804/commits/eae9a30e9c2cc748c5d3736692f906d3d53328c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librsvg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index ddcae62d66d2..0dc488a1178c 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -46,6 +46,7 @@
   imlib2,
   vips,
   xfwm4,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -222,6 +223,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (enlightenment) efl;
       inherit xfwm4;
       ffmpeg = ffmpeg.override { withSvg = true; };
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
   };
 
@@ -235,5 +237,6 @@ stdenv.mkDerivation (finalAttrs: {
     teams = [ lib.teams.gnome ];
     mainProgram = "rsvg-convert";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "librsvg-2.0" ];
   };
 })
