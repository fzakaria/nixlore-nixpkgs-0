From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.mirrorFunctionArgs: preserve callable set attributes
Date: Tue, 21 Jul 2026 23:37:48 +0000
Message-ID: <544370.patch.5a27d410ab2a@nixpkgs.nixlore.dev>
In-Reply-To: <544370@nixpkgs.nixlore.dev>
References: <544370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544370/commits/5a27d410ab2a414f7bd9ead13084c5aaa30463ea
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9a67bf03b1c1..04ab1722bd10 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1186,10 +1186,14 @@ in
     let
       fArgs = functionArgs f;
     in
-    g: {
-      __functor = self: g;
-      __functionArgs = fArgs;
-    };
+    g:
+    if isAttrs g then
+      g // { __functionArgs = fArgs; }
+    else
+      {
+        __functor = self: g;
+        __functionArgs = fArgs;
+      };
 
   /**
     Turns any non-callable values into constant functions.
