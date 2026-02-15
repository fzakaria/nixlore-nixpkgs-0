From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: move CXXFLAGS into env for structuredAttrs
Date: Sun, 15 Feb 2026 19:06:13 +0000
Message-ID: <490788.patch.d5adf1cc3e53@nixpkgs.nixlore.dev>
In-Reply-To: <490788@nixpkgs.nixlore.dev>
References: <490788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490788/commits/d5adf1cc3e53a68f6110513b948611520c1b63ce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gnuplot/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 254a29aea333..0bfe40708a63 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -92,7 +92,9 @@ stdenv.mkDerivation rec {
   ++ lib.optional withCaca "--with-caca"
   ++ lib.optional withTeXLive "--with-texdir=${placeholder "out"}/share/texmf/tex/latex/gnuplot";
 
-  CXXFLAGS = lib.optionalString (stdenv.hostPlatform.isDarwin && withQt) "-std=c++11";
+  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && withQt) {
+    CXXFLAGS = "-std=c++11";
+  };
 
   # we'll wrap things ourselves
   dontWrapGApps = true;
