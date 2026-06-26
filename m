From: "M. von Buelow" <gitcommits@von-buelow.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: enable bitmap terminals
Date: Fri, 26 Jun 2026 08:02:02 +0000
Message-ID: <535537.patch.ec2f9a2f57fb@nixpkgs.nixlore.dev>
In-Reply-To: <535537@nixpkgs.nixlore.dev>
References: <535537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535537/commits/ec2f9a2f57fb42e923168da4c45b89481391746c
X-GitHub-Login: mvonbuelow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optionally enable gnuplot bitmap terminals by passing --with-bitmap-terminals to configure.

This enables legacy bitmap-based terminal drivers (e.g. pbm, epson,
hpljii, hp500c) without introducing additional dependencies.
---
 pkgs/by-name/gn/gnuplot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index 80e87532a592..b0f5635b62ec 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     (if withX then "--with-x" else "--without-x")
     (if withQt then "--with-qt=qt5" else "--without-qt")
     (if aquaterm then "--with-aquaterm" else "--without-aquaterm")
+    "--with-bitmap-terminals"
   ]
   ++ lib.optional withCaca "--with-caca"
   ++ lib.optional withTeXLive "--with-texdir=${placeholder "out"}/share/texmf/tex/latex/gnuplot";
