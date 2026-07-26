From: "nanoknot" <nanoknot2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hunspellDicts.fr-moderne: remove the alias
Date: Sun, 26 Jul 2026 23:41:44 +0000
Message-ID: <546121.patch.2f365904d651@nixpkgs.nixlore.dev>
In-Reply-To: <546121@nixpkgs.nixlore.dev>
References: <546121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546121/commits/2f365904d65174f63ee6c90f451817fc29606fa3
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alias is causing rstudio to fail:

    $ nix-build -A nixosTests.rstudio-server
    ...
    error: 'fr-moderne' was removed because it doesn't exist upstream
    anymore

This is because the package iterates through all of the entries of the
attrset.
---
 pkgs/by-name/hu/hunspell/dictionaries.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
index 66ec6f19b1bd..90e416ae0838 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries.nix
@@ -1293,6 +1293,3 @@ rec {
     };
   };
 }
-// lib.optionalAttrs config.allowAliases {
-  fr-moderne = throw "'fr-moderne' was removed because it doesn't exist upstream anymore"; # Added 2026-07-27
-}
