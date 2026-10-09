From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lib/generators/withRecursion: cache variables
Date: Fri, 09 Oct 2026 20:21:50 +0000
Message-ID: <572234.patch.2cfa4e1e5313@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/2cfa4e1e5313a6a5abf87561866bcdc915970af1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 5ed19cd987c7..e31e5b9cd47e 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -485,11 +485,6 @@ rec {
     : The value to be evaluated recursively
   */
   withRecursion =
-    {
-      depthLimit,
-      throwOnDepthLimit ? true,
-    }:
-    assert isInt depthLimit;
     let
       specialAttrs = [
         "__functor"
@@ -498,6 +493,13 @@ rec {
         "__pretty"
       ];
       stepIntoAttr = evalNext: name: if elem name specialAttrs then id else evalNext;
+    in
+    {
+      depthLimit,
+      throwOnDepthLimit ? true,
+    }:
+    assert isInt depthLimit;
+    let
       transform =
         depth:
         if depthLimit != null && depth > depthLimit then
