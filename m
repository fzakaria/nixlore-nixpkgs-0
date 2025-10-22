From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/trivial: rewrite mod from integer modulus to mathematical modulo
Date: Wed, 22 Oct 2025 16:18:07 +0000
Message-ID: <454593.patch.c53d2ae60c3e@nixpkgs.nixlore.dev>
In-Reply-To: <454593@nixpkgs.nixlore.dev>
References: <454593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454593/commits/c53d2ae60c3e366a71ad0dc31497848f5618530a
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index a46dd8ff47ef..fa0476f95116 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -559,17 +559,17 @@ in
   max = x: y: if x > y then x else y;
 
   /**
-    Integer modulus
+    Mathematical modulus
 
     # Inputs
 
-    `base`
+    `dividend`
 
-    : 1\. Function argument
+    : The number to be divided
 
-    `int`
+    `divisor`
 
-    : 2\. Function argument
+    : The number by which to divide
 
     # Examples
     :::{.example}
@@ -580,11 +580,25 @@ in
     => 1
     mod 1 10
     => 1
+    mod (-1) 10
+    => 9
+    mod 10 (-3)
+    => 1
+    mod 5.5 2
+    => 1.5
+    mod (-3.7) 2.5
+    => 1.3
     ```
 
     :::
   */
-  mod = base: int: base - (int * (builtins.div base int));
+  mod =
+    dividend: divisor:
+    let
+      quotient = builtins.floor (dividend / divisor);
+      remainder = dividend - quotient * divisor;
+    in
+    if remainder < 0 then remainder + lib.abs divisor else remainder;
 
   /**
     C-style remainder
