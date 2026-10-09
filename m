From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib/generators/toDhall: cache variable
Date: Fri, 09 Oct 2026 20:21:52 +0000
Message-ID: <572234.patch.16f4e1482d39@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/16f4e1482d39ee588c78bd00f5d7be0b69278b78
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 366fb0241d19..1f3f56a48a6c 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -755,11 +755,11 @@ rec {
     : The value to be converted to Dhall
   */
   toDhall =
-    { }@args:
-    v:
     let
       concatItems = concatStringsSep ", ";
     in
+    { }@args:
+    v:
     if isAttrs v then
       "{ ${concatItems (mapAttrsToList (key: value: "${key} = ${toDhall args value}") v)} }"
     else if isList v then
