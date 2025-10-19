From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: add inheritFunctionArgs
Date: Sun, 19 Oct 2025 18:08:02 +0000
Message-ID: <453578.patch.471684fa608f@nixpkgs.nixlore.dev>
In-Reply-To: <453578@nixpkgs.nixlore.dev>
References: <453578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453578/commits/471684fa608f8ad6a2923fdd2bd694e668a5f7ce
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  1 +
 lib/trivial.nix | 52 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 3eb2ecc308a4..e593841897a5 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -163,6 +163,7 @@ let
         isFunction
         toFunction
         mirrorFunctionArgs
+        inheritFunctionArgs
         fromHexString
         toHexString
         toBaseDigits
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9c4deafb402c..2099f7705fbf 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1093,6 +1093,58 @@ in
     in
     g: setFunctionArgs g fArgs;
 
+  /**
+    `inheritFunctionArgs f g` creates a new function `g'` with the same behavior as `g` (`g' x == g x`)
+    but whose function arguments inherit from both `f` and `g`, with `g` overriding duplicates.
+    In other words, `g'` keeps all argument metadata of `g` and adds any missing ones from `f`.
+
+    # Inputs
+
+    `f`
+
+    : Source function providing argument metadata to inherit
+
+    `g`
+
+    : Target function that receives (inherits) argument metadata
+
+    # Type
+
+    ```
+    inheritFunctionArgs :: (a -> b) -> (a -> c) -> (a -> c)
+    ```
+
+    # Examples
+    :::{.example}
+    ## `delib.trivial.inheritFunctionArgs` usage example
+
+    ```nix
+    addab = {a, b, unused ? 1}: a + b
+    lib.functionArgs addab
+    => { a = false; b = false; unused = true; }
+
+    addab1 = {unused, ...}@attrs: addab attrs * unused
+    lib.functionArgs addab1
+    => { unused = false; }
+
+    addab1' = lib.inheritFunctionArgs addab addab1
+    addab1' { a = 2; b = 4; unused = 10; }
+    => 60
+
+    lib.functionArgs addab1'
+    => { a = false; b = false; unused = false; }
+    ```
+
+    :::
+  */
+  inheritFunctionArgs =
+    f: g:
+    let
+      fArgs = functionArgs f;
+      gArgs = functionArgs g;
+    in
+    lib.setFunctionArgs g (fArgs // gArgs);
+
   /**
     Turns any non-callable values into constant functions.
     Returns callable values as is.
