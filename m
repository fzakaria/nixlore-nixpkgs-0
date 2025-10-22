From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/trivial: add rem
Date: Wed, 22 Oct 2025 16:18:05 +0000
Message-ID: <454593.patch.0eda3aa7ca94@nixpkgs.nixlore.dev>
In-Reply-To: <454593@nixpkgs.nixlore.dev>
References: <454593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454593/commits/0eda3aa7ca94e589474d33f9450ae3520942bf90
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  1 +
 lib/trivial.nix | 45 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 3eb2ecc308a4..7d0f3fe31764 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -151,6 +151,7 @@ let
         isInOldestRelease
         oldestSupportedReleaseIsAtLeast
         mod
+        rem
         compare
         splitByAndCompare
         seq
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9c4deafb402c..4869d80f22d1 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -586,6 +586,51 @@ in
   */
   mod = base: int: base - (int * (builtins.div base int));
 
+  /**
+    C-style remainder
+
+    # Inputs
+
+    `dividend`
+
+    : The number to be divided
+
+    `divisor`
+
+    : The number by which to divide
+
+    # Examples
+    :::{.example}
+    ## `lib.trivial.rem` usage example
+
+    ```nix
+    rem 11 10
+    # => 1
+    rem 1 10
+    # => 1
+    rem (-1) 10
+    # => -1
+    rem 10 (-3)
+    # => 1
+    rem 5.5 2
+    # => 1.5
+    rem (-3.7) 2.5
+    # => -1.2
+    ```
+
+    :::
+  */
+  rem =
+    dividend: divisor:
+    let
+      quotient =
+        if dividend >= 0 then
+          builtins.floor (dividend / divisor)
+        else
+          -builtins.floor (-dividend / divisor);
+    in
+    dividend - quotient * divisor;
+
   ## Comparisons
 
   /**
