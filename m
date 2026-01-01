From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix or-as-identifier
Date: Thu, 01 Jan 2026 13:35:55 +0000
Message-ID: <475901.patch.272930fec6b6@nixpkgs.nixlore.dev>
In-Reply-To: <475901@nixpkgs.nixlore.dev>
References: <475901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475901/commits/272930fec6b63348fa8a7dc3e863b6b4b79ca728
X-GitHub-Login: nixpkgs-ci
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
index 657545714448..6d4b8acd0ef9 100644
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
index 993cfb5525a1..8d9a0aee11ee 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -436,7 +436,7 @@ rec {
     else if all isAttrs list then
       foldl' lib.mergeAttrs { } list
     else if all isBool list then
-      foldl' lib.or false list
+      foldl' lib."or" false list
     else if all isString list then
       lib.concatStrings list
     else if all isInt list && all (x: x == head list) list then
diff --git a/lib/trivial.nix b/lib/trivial.nix
index ada83b8fb4be..17a0c6917b8f 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -180,7 +180,7 @@ in
 
     : 2\. Function argument
   */
-  or = x: y: x || y;
+  "or" = x: y: x || y;
 
   /**
     boolean “and”
