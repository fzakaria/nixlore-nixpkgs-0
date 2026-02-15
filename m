From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git: avoid rebuilds on non-Darwin for now
Date: Sun, 15 Feb 2026 17:16:16 +0000
Message-ID: <490757.patch.b296e3ec29ab@nixpkgs.nixlore.dev>
In-Reply-To: <490757@nixpkgs.nixlore.dev>
References: <490757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490757/commits/b296e3ec29abbae57a8bd06617b80836364874be
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 49be29b17628..0706590fe968 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -130,6 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://lore.kernel.org/git/20251201031040.1120091-1-brianmlyles@gmail.com/raw";
       hash = "sha256-vvhbvg74OIMzfksHiErSnjOZ+W0M/T9J8GOQ4E4wKbU=";
     })
+  ]
+  ++ lib.optionals osxkeychainSupport [
     # Fix build failure on Darwin when building Keychain integration
     # See https://github.com/git/git/pull/2188 and https://github.com/Homebrew/homebrew-core/pull/266961
     (fetchurl {
@@ -138,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-7jTiMM5XFRDj/srtVf8olW62T/mesqLcyRp3NZJcid8=";
     })
   ]
-  ++ lib.optionals rustSupport [
+  ++ lib.optionals (rustSupport && osxkeychainSupport) [
     # The above patch doesn’t work with Rust support enabled.
     ./osxkeychain-link-rust_lib.patch
   ]
