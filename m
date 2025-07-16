From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] UFAS fonts: fix disappearing source
Date: Wed, 16 Jul 2025 02:51:07 +0000
Message-ID: <425659.patch.4be5ccab559a@nixpkgs.nixlore.dev>
In-Reply-To: <425659@nixpkgs.nixlore.dev>
References: <425659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425659/commits/4be5ccab559a7c668dd9f5b2324b9e821712b02d
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

archive.org dropped some of its snapshots which broke the source URLs.
Switch to using an older snapshot at archive.org.
---
 pkgs/data/fonts/gdouros/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
index 9e47b342c86b..d6244752efec 100644
--- a/pkgs/data/fonts/gdouros/default.nix
+++ b/pkgs/data/fonts/gdouros/default.nix
@@ -74,7 +74,7 @@ let
       inherit pname version;
 
       src = fetchzip {
-        url = "https://web.archive.org/web/20240212172059/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
+        url = "https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
         stripRoot = false;
         inherit hash;
       };
@@ -91,12 +91,12 @@ let
 
       meta = {
         inherit description;
-        # see https://web.archive.org/web/20240212172059/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
+        # see https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
         # quite draconian: non-commercial, no modifications,
         # no redistribution, "a single instantiation and no
         # network installation"
         license = lib.licenses.unfree;
-        homepage = "https://web.archive.org/web/20240212172059/https://dn-works.com/ufas/";
+        homepage = "https://web.archive.org/web/20221006174450/https://dn-works.com/ufas/";
       };
     };
 in
