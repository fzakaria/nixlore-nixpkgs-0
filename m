From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.literalCode: init
Date: Thu, 04 Dec 2025 17:08:46 +0000
Message-ID: <467878.patch.56cee4ffd370@nixpkgs.nixlore.dev>
In-Reply-To: <467878@nixpkgs.nixlore.dev>
References: <467878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467878/commits/56cee4ffd37062d7598c36d064287ba86b2facd1
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 43 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index 42f451bd8674..e6b51fb0603e 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -707,6 +707,49 @@ rec {
         inherit text;
       };
 
+  /**
+    For use in the `defaultText` and `example` option attributes. Causes the
+    given string to be rendered verbatim in the documentation as a code
+    block with the language bassed on the provided input tag.
+
+    If you wish to render Nix code, please see `literalExpression`.
+
+    # Examples
+    :::{.example}
+    ## `literalCode` usage example
+
+    ```nix
+    myPythonScript = mkOption {
+      type = types.str;
+      description = ''
+        Example python script used by a module
+      '';
+      example = literalCode "python" ''
+        print("Hello world!")
+      '';
+    };
+    ```
+
+    :::
+
+    # Inputs
+
+    `languageTag`
+
+    : The language tag to use when producing the code block (i.e. `js`, `rs`, etc).
+
+    `text`
+
+    : The text to render as a Nix expression
+  */
+  literalCode =
+    languageTag: text:
+    lib.literalMD ''
+      ```${languageTag}
+      ${text}
+      ```
+    '';
+
   /**
     For use in the `defaultText` and `example` option attributes. Causes the
     given MD text to be inserted verbatim in the documentation, for when
