From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.trivial: add boolToBit
Date: Thu, 18 Sep 2025 00:35:54 +0000
Message-ID: <443913.patch.7dbbaba36017@nixpkgs.nixlore.dev>
In-Reply-To: <443913@nixpkgs.nixlore.dev>
References: <443913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443913/commits/7dbbaba360177fdbfb667c776942ace1ba959025
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  1 +
 lib/trivial.nix | 38 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 3eb2ecc308a4..30a00d04bb22 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -128,6 +128,7 @@ let
         bitNot
         boolToString
         boolToYesNo
+        boolToBit
         mergeAttrs
         flip
         defaultTo
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9c4deafb402c..691b1d1beb6c 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -260,6 +260,44 @@ in
   */
   boolToYesNo = b: if b then "yes" else "no";
 
+  /**
+    Converts a boolean to a bit (an integer with value 0 or 1).
+
+    This function uses the integers 1 and 0 to represent boolean values,
+    where `true` maps to 1 and `false` maps to 0.
+
+    Note that in many shell contexts, an exit code of 0 indicates success,
+    while 1 indicates failure. This function's mapping is inverted from that
+    convention.
+
+    # Inputs
+
+    `b`
+
+    : The boolean to convert
+
+    # Type
+
+    ```
+    boolToBit :: bool -> int
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.trivial.boolToBit` usage example
+
+    ```nix
+    lib.trivial.boolToBit true
+    => 1
+    ```
+    ```nix
+    lib.trivial.boolToBit false
+    => 0
+    ```
+    :::
+  */
+  boolToBit = b: if b then 1 else 0;
+
   /**
     Merge two attribute sets shallowly, right side trumps left
 
