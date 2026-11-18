From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups: do not use configureFlagsArray
Date: Wed, 18 Nov 2026 19:26:56 +0000
Message-ID: <590032.patch.2edcab0e3d81@nixpkgs.nixlore.dev>
In-Reply-To: <590032@nixpkgs.nixlore.dev>
References: <590032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590032/commits/2edcab0e3d8177372443967911e1e5c3470bb749
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs, configureFlags is the (only) array that should be used.
---
 pkgs/by-name/cu/cups/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 2a39faf06a7e..03897dfa2332 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   # AR has to be an absolute path
   preConfigure = ''
     export AR="${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar"
-    configureFlagsArray+=(
+    configureFlags+=(
       # Put just lib/* and locale into $lib; this didn't work directly.
       # lib/cups is moved back to $out in postInstall.
       # Beware: some parts of cups probably don't fully respect these.
