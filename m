From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib.generators.toGitINI: avoid concatenating and mapping on non-lists
Date: Thu, 21 May 2026 22:33:27 +0000
Message-ID: <522818.patch.69bb7293960e@nixpkgs.nixlore.dev>
In-Reply-To: <522818@nixpkgs.nixlore.dev>
References: <522818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522818/commits/69bb7293960eefd236c2e258fb8ec69d56a28b58
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index b742797bb627..4106e9af6581 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -401,11 +401,11 @@ rec {
 
       # generation for multiple ini values
       mkKeyValue =
-        k: v:
         let
-          mkKeyValue = mkKeyValueDefault { inherit mkValueString; } " = " k;
+          mkKeyValue = mkKeyValueDefault { inherit mkValueString; } " = ";
+          attrToString = k: v: "\t" + mkKeyValue k v;
         in
-        concatStringsSep "\n" (map (kv: "\t" + mkKeyValue kv) (toList v));
+        k: v: if isList v then concatStringsSep "\n" (map (attrToString k) v) else attrToString k v;
 
       # converts { a.b.c = 5; } to { "a.b".c = 5; } for toINI
       gitFlattenAttrs =
