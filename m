From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspell: stop using `or` identifier unquoted
Date: Wed, 17 Dec 2025 17:42:31 +0000
Message-ID: <471729.patch.7e51153b24ae@nixpkgs.nixlore.dev>
In-Reply-To: <471729@nixpkgs.nixlore.dev>
References: <471729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471729/commits/7e51153b24aedc4430e26b81d29e984210daa23f
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to be deprecated in Lix:
https://gerrit.lix.systems/c/lix/+/4764/6

The Oriya language is spoken by about 37 million people in India
according to Wikipedia, but I am guessing the dictionary is not actually
used that often by nixpkgs users. Either way quoting it in nixpkgs is
totally non-breaking for users of nixpkgs.
---
 pkgs/development/libraries/aspell/dictionaries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index a6dcfb87acc5..800bda26bd7d 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -811,7 +811,7 @@ rec {
     meta.license = lib.licenses.gpl2Only;
   };
 
-  or = buildOfficialDict {
+  "or" = buildOfficialDict {
     language = "or";
     version = "0.03-1";
     fullName = "Oriya";
