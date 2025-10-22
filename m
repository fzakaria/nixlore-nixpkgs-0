From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/trivial: add abs
Date: Wed, 22 Oct 2025 16:18:06 +0000
Message-ID: <454593.patch.21732c6a4af6@nixpkgs.nixlore.dev>
In-Reply-To: <454593@nixpkgs.nixlore.dev>
References: <454593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454593/commits/21732c6a4af64e840f2b4afb817c02e4258efe09
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  1 +
 lib/trivial.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 7d0f3fe31764..3172455b5bf0 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -152,6 +152,7 @@ let
         oldestSupportedReleaseIsAtLeast
         mod
         rem
+        abs
         compare
         splitByAndCompare
         seq
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 4869d80f22d1..a46dd8ff47ef 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -631,6 +631,32 @@ in
     in
     dividend - quotient * divisor;
 
+  /**
+    Absolute value
+
+    # Inputs
+
+    `n`
+
+    : A number
+
+    # Examples
+    :::{.example}
+    ## `lib.trivial.abs` usage example
+
+    ```nix
+    abs 1
+    # => 1
+    abs -1
+    # => 1
+    abs -12.34
+    # => 12.34
+    ```
+
+    :::
+  */
+  abs = n: if n < 0 then -n else n;
+
   ## Comparisons
 
   /**
