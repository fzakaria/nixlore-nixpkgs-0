From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/customisation: fix callPackageWith example formatting
Date: Wed, 01 Jul 2026 14:53:25 +0000
Message-ID: <537454.patch.ef4291232e57@nixpkgs.nixlore.dev>
In-Reply-To: <537454@nixpkgs.nixlore.dev>
References: <537454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454/commits/ef4291232e57ebbe3e10b264a768cb98438a92f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converts the plain markdown code blocks in the `callPackageWith`
docstring into the standard `nixdoc` `:::{.example}` format.

Resolves the inline TODO.

Assisted-by: Gemini Pro 3.5
---
 lib/customisation.nix | 40 ++++++++++++++++++++++------------------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 15be5bbe634c..6dad94050391 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -264,28 +264,32 @@ rec {
     arguments automatically.  The function is called with the
     arguments `args`, but any missing arguments are obtained from
     `autoArgs`.  This function is intended to be partially
-    parameterised, e.g.,
-
-      ```nix
-      callPackage = callPackageWith pkgs;
-      pkgs = {
-        libfoo = callPackage ./foo.nix { };
-        libbar = callPackage ./bar.nix { };
-      };
-      ```
+    parameterised.
 
     If the `libbar` function expects an argument named `libfoo`, it is
-    automatically passed as an argument.  Overrides or missing
-    arguments can be supplied in `args`, e.g.
+    automatically passed as an argument. Overrides or missing
+    arguments can be supplied in `args`.
 
-      ```nix
-      libbar = callPackage ./bar.nix {
-        libfoo = null;
-        enableX11 = true;
-      };
-      ```
+    # Examples
+
+    :::{.example}
+    ## `lib.customisation.callPackageWith` usage example
 
-    <!-- TODO: Apply "Example:" tag to the examples above -->
+    ```nix
+    callPackage = callPackageWith pkgs;
+    pkgs = {
+      libfoo = callPackage ./foo.nix { };
+      libbar = callPackage ./bar.nix { };
+    };
+
+    # Overriding or supplying missing arguments
+    libbar = callPackage ./bar.nix {
+      libfoo = null;
+      enableX11 = true;
+    };
+    ```
+
+    :::
 
     # Inputs
 
