From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] haskellPackages.splitmix: vendor patch from opened pr
Date: Fri, 02 Jan 2026 22:16:05 +0000
Message-ID: <476389.patch.7fadc19a57d0@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/7fadc19a57d04a0c3eec21b0d37b324fba6bb12d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix | 5 +----
 .../patches/splitmix-update-ghcjs-condition.patch            | 0
 2 files changed, 1 insertion(+), 4 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/splitmix-update-ghcjs-condition.patch

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 3d2268de643f..11aa6345dfac 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -60,10 +60,7 @@ with haskellLib;
   ];
 
   # https://github.com/haskellari/splitmix/pull/75
-  splitmix = appendPatch (pkgs.fetchpatch {
-    url = "https://github.com/haskellari/splitmix/commit/7ffb3158f577c48ab5de774abea47767921ef3e9.patch";
-    sha256 = "sha256-n2q4FGf/pPcI1bhb9srHjHLzaNVehkdN6kQgL0F4MMg=";
-  }) super.splitmix;
+  splitmix = appendPatch ./pathces/splitmix-update-ghcjs-condition.patch super.splitmix;
 
   # See https://gitlab.haskell.org/ghc/ghc/-/issues/26019#note_621324, without this flag the build OOMs
   SHA = haskellLib.appendConfigureFlag "--ghc-option=-fignore-interface-pragmas" super.SHA;
diff --git a/pkgs/development/haskell-modules/patches/splitmix-update-ghcjs-condition.patch b/pkgs/development/haskell-modules/patches/splitmix-update-ghcjs-condition.patch
new file mode 100644
index 000000000000..e69de29bb2d1
