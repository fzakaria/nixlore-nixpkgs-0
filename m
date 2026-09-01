From: "nuexq" <nuexqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioskeley-mono: v2.0.0 -> v2.1.0
Date: Tue, 01 Sep 2026 15:24:46 +0000
Message-ID: <558834.patch.2b09b7010162@nixpkgs.nixlore.dev>
In-Reply-To: <558834@nixpkgs.nixlore.dev>
References: <558834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558834/commits/2b09b7010162ec3349754b3a2b3536b64968b38a
X-GitHub-Login: nuexq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ioskeley-mono/default.nix | 132 +++++++---------------
 1 file changed, 42 insertions(+), 90 deletions(-)

diff --git a/pkgs/data/fonts/ioskeley-mono/default.nix b/pkgs/data/fonts/ioskeley-mono/default.nix
index a60fdeea644b..675f037b1075 100644
--- a/pkgs/data/fonts/ioskeley-mono/default.nix
+++ b/pkgs/data/fonts/ioskeley-mono/default.nix
@@ -3,18 +3,19 @@
   stdenvNoCC,
   fetchzip,
   installFonts,
+
+  width ? "Normal",
+  hinted ? true,
 }:
 
 let
-  version = "v2.0.0";
+  version = "v2.1.0";
 
   mkFont =
     {
-      width,
       variant ? "",
       hash,
       isNF ? false,
-      hinted ? true,
     }:
     let
       fileName = "IoskeleyMono${if variant != "" then "-${variant}" else ""}${
@@ -24,12 +25,10 @@ let
 
       pname =
         let
-          wPart = "-${lib.toLower width}";
           vPart = if variant != "" then "-${variant}" else "";
           nfPart = if isNF then "-NF" else "";
-          hPart = if !hinted && !isNF then "-unhinted" else "";
         in
-        "ioskeley-mono${wPart}${vPart}${nfPart}${hPart}";
+        "ioskeley-mono${vPart}${nfPart}";
     in
     stdenvNoCC.mkDerivation {
       inherit pname version;
@@ -54,89 +53,42 @@ let
         maintainers = with lib.maintainers; [ nuexq ];
       };
     };
-
-  allWidths = [
-    "Normal"
-    "SemiCondensed"
-    "Condensed"
-  ];
-
-  mkWidths =
-    {
-      suffix ? "",
-      withHinting ? false,
-      ...
-    }@args:
-    let
-      mkWidthSet =
-        hinted:
-        map (w: {
-          name = "${lib.strings.toLower (builtins.substring 0 1 w)}${builtins.substring 1 (-1) w}${
-            if suffix != "" then "-${suffix}" else ""
-          }${if !hinted then "-unhinted" else ""}";
-
-          value = mkFont (
-            {
-              width = w;
-              inherit hinted;
-            }
-            // (removeAttrs args [
-              "suffix"
-              "withHinting"
-            ])
-          );
-        }) allWidths;
-    in
-    lib.listToAttrs (
-      if withHinting then
-        lib.concatMap (h: mkWidthSet h) [
-          true
-          false
-        ]
-      else
-        mkWidthSet true
-    );
 in
-
-# Standard
-mkWidths {
-  hash = "sha256-EJDlA18XZPq7vhtpw/74n5s1NmTy0/DLu2oYB7OuvbA=";
-  withHinting = true;
-}
-
-# Term
-// mkWidths {
-  suffix = "term";
-  variant = "Term";
-  hash = "sha256-E7I7gmu9EOaCKn4JOFkCjHP/I/1wadRkZoCxVfm+b1k=";
-  withHinting = true;
-}
-
-// mkWidths {
-  suffix = "term-NF";
-  variant = "Term";
-  isNF = true;
-  hash = "sha256-GiMI2YTl20K+zUObcFNzgP1ivm7pH2zHWFG15gFgasg=";
-}
-
-# NL
-// mkWidths {
-  suffix = "NL";
-  variant = "NL";
-  hash = "sha256-dNOpQJ1VOrjcKS/UtPXKUP9W0gaxFMvH4aa+xK2hg2w=";
-  withHinting = true;
-}
-
-// mkWidths {
-  suffix = "NL-NF";
-  variant = "NL";
-  isNF = true;
-  hash = "sha256-N7mtM/aQwps77u907z8Rop3RftRGR4K8zDXFX8xWq5w=";
-}
-
-# Nerd Font Standard
-// mkWidths {
-  suffix = "NF";
-  isNF = true;
-  hash = "sha256-Nt8EaVhKvlb9BMKQe4l5iNGcPLzKba6KScIWZbcL8gA=";
+{
+  # Standard
+  standard = mkFont {
+    hash = "sha256-1WGAPwbfSG3fpssUTnHCTVI8eKNHSHWHdfdq4JUQ9ls=";
+  };
+
+  # Term
+  term = mkFont {
+    variant = "Term";
+    hash = "sha256-Ei6cRAMC9C62X8coHsTMvfPZfloiUp+A4HeT89df3pk=";
+  };
+
+  # Term Nerd Font
+  term-nf = mkFont {
+    variant = "Term";
+    isNF = true;
+    hash = "sha256-joAhNADErBErDqTrNelJ0ulGZCN/OUZ1SMYyU++7l6U=";
+  };
+
+  # NL
+  nl = mkFont {
+    variant = "NL";
+    hash = "sha256-3zqO7W23Zcdz7L8cO0A8oAH0PQqYUNwKiKnAmN/Ja8s=";
+  };
+
+  # NL Nerd Font
+  nl-nf = mkFont {
+    variant = "NL";
+    isNF = true;
+    hash = "sha256-3eTVqMlLx/AF3aoTbQ68Qzhr5nQzWIKt4HWZZsH2yE0=";
+  };
+
+  # Nerd Font Standard
+  nf = mkFont {
+    isNF = true;
+    hash = "sha256-b0mqhLeDT+uYPYiOKB+cxc5M1TtFkICKAmlcmW3IjDg=";
+  };
 }
