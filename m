From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] execline: add passthru.quoteArgs
Date: Fri, 01 Aug 2025 13:51:43 +0000
Message-ID: <430131.patch.6ee284dffdd5@nixpkgs.nixlore.dev>
In-Reply-To: <430131@nixpkgs.nixlore.dev>
References: <430131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430131/commits/6ee284dffdd536da975602de47d384495baf6261
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/execline/default.nix     | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index 0f7ae2d61e09..3deed1504937 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -96,4 +96,48 @@ skawarePackages.buildPackage {
         execlineb -W test.el
       '';
     };
+
+  # Flatten a command-line that uses lists for
+  # execline blocks into the quoted block format.
+  #
+  # Typically an execline script is parsed by the
+  # execlineb program which converts a multi-dimensional
+  # collection of blocks into a one-dimensional command line
+  # which it then launches into.
+  #
+  # This function is a pure-Nix replacement for execlineb in
+  # cases where no handling of positional arguments is needed.
+  #
+  # The resulting command-line is intended to be directly exec'ed,
+  # and not used within a shell.
+  #
+  # https://skarnet.org/software/execline/el_semicolon.html
+  passthru.quoteArgs =
+    let
+      f = builtins.foldl' (
+        acc: arg:
+        acc ++ (if builtins.isList arg then map (w: " ${w}") (f arg) ++ [ "" ] else [ (toString arg) ])
+      ) [ ];
+    in
+    f;
+
+  passthru.tests.quoteArgs = lib.assertMsg (
+    builtins.toJSON (
+      execline.passthru.quoteArgs [
+        "define"
+        "FOO"
+        ""
+        "foreground"
+        [
+          "echo"
+          "\${FOO}"
+          "rm"
+          "-rf"
+          "/"
+        ]
+        "echo"
+        1
+      ]
+    ) == ''["define","FOO","","foreground"," echo"," ''${FOO}"," rm"," -rf"," /","","echo","1"]''
+  ) "quoteArgs test failed";
 }
