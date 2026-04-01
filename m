From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipamjfont: use installFonts
Date: Wed, 01 Apr 2026 12:38:51 +0000
Message-ID: <505684.patch.6c0abe1d05a6@nixpkgs.nixlore.dev>
In-Reply-To: <505684@nixpkgs.nixlore.dev>
References: <505684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505684/commits/6c0abe1d05a69004443bfaaba78801d95ba884c8
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipamjfont/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ip/ipamjfont/package.nix b/pkgs/by-name/ip/ipamjfont/package.nix
index 1f11aa4f7df0..ac74a663fef3 100644
--- a/pkgs/by-name/ip/ipamjfont/package.nix
+++ b/pkgs/by-name/ip/ipamjfont/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
   writeShellApplication,
   curl,
   gnugrep,
@@ -22,13 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       stripRoot = false;
     };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 *.ttf -t "$out/share/fonts/truetype/"
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru = {
     updateScript = lib.getExe (writeShellApplication {
