From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lib.fetchers.normalizeHash: move lib inherits to toplevel
Date: Wed, 20 May 2026 02:11:24 +0000
Message-ID: <522121.patch.1095dc1dd2a3@nixpkgs.nixlore.dev>
In-Reply-To: <522121@nixpkgs.nixlore.dev>
References: <522121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522121/commits/1095dc1dd2a3ec219ca58b1bc9c452fe16540e59
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index 402c18ab1fc4..f05c57a898e6 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -11,6 +11,19 @@ let
     sha256 = lib.fakeSha256;
     sha512 = lib.fakeSha512;
   };
+
+  inherit (lib)
+    concatMapStringsSep
+    head
+    tail
+    throwIf
+    ;
+  inherit (lib.attrsets)
+    attrsToList
+    intersectAttrs
+    removeAttrs
+    optionalAttrs
+    ;
 in
 rec {
 
@@ -94,19 +107,6 @@ rec {
       required ? true,
     }:
     let
-      inherit (lib)
-        concatMapStringsSep
-        head
-        tail
-        throwIf
-        ;
-      inherit (lib.attrsets)
-        attrsToList
-        intersectAttrs
-        removeAttrs
-        optionalAttrs
-        ;
-
       inherit (commonH hashTypes) hashNames hashSet;
     in
     args:
