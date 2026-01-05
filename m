From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] treewide: fix or-as-identifier
Date: Mon, 05 Jan 2026 21:00:18 +0000
Message-ID: <477278.patch.f58a071a286b@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/f58a071a286b4001fd1dae2f233b9658a7380764
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lix will soon warn, and in the future, error when `or` is used as an
identifier. This commit fix those cases.

(cherry picked from commit 511bf56650e7a29dde9e48ee1e06ec3250df140c)
---
 lib/default.nix | 2 +-
 lib/options.nix | 2 +-
 lib/trivial.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 044277fa24f5..f3499e60578d 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -119,7 +119,7 @@ let
         const
         pipe
         concat
-        or
+        "or"
         and
         xor
         bitAnd
diff --git a/lib/options.nix b/lib/options.nix
index b1db6ff76e46..216656e00d50 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -433,7 +433,7 @@ rec {
     else if all isAttrs list then
       foldl' lib.mergeAttrs { } list
     else if all isBool list then
-      foldl' lib.or false list
+      foldl' lib."or" false list
     else if all isString list then
       lib.concatStrings list
     else if all isInt list && all (x: x == head list) list then
diff --git a/lib/trivial.nix b/lib/trivial.nix
index e940a67d778d..c4bb2bdb3d7c 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -180,7 +180,7 @@ in
 
     : 2\. Function argument
   */
-  or = x: y: x || y;
+  "or" = x: y: x || y;
 
   /**
     boolean “and”
