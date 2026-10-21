From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] game-music-emu: enable structuredAttrs
Date: Wed, 21 Oct 2026 22:17:49 +0000
Message-ID: <577064.patch.9cd7da7aeb32@nixpkgs.nixlore.dev>
In-Reply-To: <577064@nixpkgs.nixlore.dev>
References: <577064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577064/commits/9cd7da7aeb32e847bfd06e8e717e2a361d0cddab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/game-music-emu/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
index 6a69d9184cd6..8a4f9154bfad 100644
--- a/pkgs/by-name/ga/game-music-emu/package.nix
+++ b/pkgs/by-name/ga/game-music-emu/package.nix
@@ -27,12 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   # It used to reference it, in the past, but thanks to the postFixup hook, now
   # it doesn't.
-  disallowedReferences = [ stdenv.cc.cc ];
+  outputChecks.out.disallowedReferences = [ stdenv.cc.cc ];
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     remove-references-to -t ${stdenv.cc.cc} "$(readlink -f $out/lib/libgme.so)"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/libgme/game-music-emu/";
     description = "Collection of video game music file emulators";
