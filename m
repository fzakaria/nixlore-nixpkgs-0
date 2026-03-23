From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] comic-mono: use installFonts hook
Date: Mon, 23 Mar 2026 18:51:43 +0000
Message-ID: <502765.patch.a9ced6e8fa3d@nixpkgs.nixlore.dev>
In-Reply-To: <502765@nixpkgs.nixlore.dev>
References: <502765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502765/commits/a9ced6e8fa3dfc19c86ec1aa6cfcfb7ea03d2c51
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comic-mono/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/comic-mono/package.nix b/pkgs/by-name/co/comic-mono/package.nix
index 2000b880e405..a1728fa40764 100644
--- a/pkgs/by-name/co/comic-mono/package.nix
+++ b/pkgs/by-name/co/comic-mono/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,12 +16,11 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-q8NxrluWuH23FfRlntIS0MDdl3TkkGE7umcU2plS6eU=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts
-    cp *.ttf $out/share/fonts
-
     mkdir -p $out/etc/fonts/conf.d
     ln -s ${./comic-mono-weight.conf} $out/etc/fonts/conf.d/30-comic-mono.conf
 
