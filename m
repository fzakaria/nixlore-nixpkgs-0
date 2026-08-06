From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.lists.findFirstIndex: reimplement without indexing
Date: Thu, 06 Aug 2026 23:22:00 +0000
Message-ID: <550034.patch.2fe51f1a7aa7@nixpkgs.nixlore.dev>
In-Reply-To: <550034@nixpkgs.nixlore.dev>
References: <550034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550034/commits/2fe51f1a7aa7a36852401dee7e7e5985ae461b61
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index e2e24244ff28..819b6d7fc6ed 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -646,11 +646,28 @@ rec {
     :::
   */
   findFirst =
+    let
+      init = {
+        found = false;
+      };
+    in
     pred: default: list:
     let
-      index = findFirstIndex pred null list;
+      result = foldl' (
+        acc: el:
+        if !acc.found && pred el then
+          # We haven't found a match yet, and the current element passes the
+          # predicate!
+          {
+            found = true;
+            value = el;
+          }
+        else
+          # There's already a match, or the current element fails the predicate
+          acc
+      ) init list;
     in
-    if index == null then default else elemAt list index;
+    if result.found then result.value else default;
 
   /**
     Returns true if function `pred` returns true for at least one
