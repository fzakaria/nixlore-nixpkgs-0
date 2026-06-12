From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] factor: add hello-world test
Date: Fri, 12 Jun 2026 21:02:48 +0000
Message-ID: <531149.patch.894f50c676d2@nixpkgs.nixlore.dev>
In-Reply-To: <531149@nixpkgs.nixlore.dev>
References: <531149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531149/commits/894f50c676d2837b98af044c2e5b366ade9fed69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3678d107b74d4cd2f367cf33b29b0980a3aaf066)
---
 .../factor-lang/test/hello-world/default.nix  | 56 +++++++++++++++++++
 .../test/hello-world/extra/hello/author.txt   |  1 +
 .../hello-world/extra/hello/cli/author.txt    |  1 +
 .../hello-world/extra/hello/cli/cli.factor    | 13 +++++
 .../test/hello-world/extra/hello/hello.factor |  7 +++
 .../compilers/factor-lang/wrapper.nix         | 13 +++++
 6 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/default.nix
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/author.txt
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/author.txt
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/cli.factor
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor

diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/default.nix b/pkgs/development/compilers/factor-lang/test/hello-world/default.nix
new file mode 100644
index 000000000000..a84260381291
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/default.nix
@@ -0,0 +1,56 @@
+# Builds hello-world Factor application using buildFactorApplication & verifies
+# source-to-binary that the resulting app prints "Hello, $NAME" depending on
+# `--name` flag.
+{
+  lib,
+  runCommandLocal,
+  buildFactorApplication,
+  buildFactorVocab,
+}:
+
+let
+  fs = lib.fileset;
+
+  factorFilter =
+    file:
+    lib.lists.any file.hasExt [
+      "factor"
+      "txt"
+    ];
+
+  version = "0-test";
+
+  vocab = buildFactorVocab {
+    inherit version;
+    pname = "hello";
+    src = fs.toSource {
+      root = ./extra;
+      fileset = fs.difference (fs.fileFilter factorFilter ./extra/hello) ./extra/hello/cli;
+    };
+    vocabName = "hello";
+  };
+
+  app = buildFactorApplication {
+    inherit version;
+    pname = "hello-cli";
+    src = fs.toSource {
+      root = ./extra;
+      fileset = fs.fileFilter factorFilter ./extra/hello/cli;
+    };
+    vocabName = "hello.cli";
+    binName = "hello";
+    extraVocabs = [ vocab ];
+  };
+in
+runCommandLocal "assert-factor-hello-world"
+  {
+    env.expected = "Hello, Nixpkgs";
+  }
+  ''
+    output="$(${lib.getExe app} --name "Nixpkgs")"
+    if [ "$output" != "$expected" ]; then
+      echo "FAIL: expected “$expected”; got “$output”" >&2
+      exit 1
+    fi
+    touch "$out"
+  ''
diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/author.txt b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/author.txt
new file mode 100644
index 000000000000..95fc5a77b470
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/author.txt
@@ -0,0 +1 @@
+toastal
diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/author.txt b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/author.txt
new file mode 100644
index 000000000000..95fc5a77b470
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/author.txt
@@ -0,0 +1 @@
+toastal
diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/cli.factor b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/cli.factor
new file mode 100644
index 000000000000..027ddd7bc9f0
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/cli/cli.factor
@@ -0,0 +1,13 @@
+! SPDX-License-Identifier: 0BSD
+USING: command-line combinators io kernel namespaces sequences hello ;
+
+IN: hello.cli
+
+: main ( -- )
+    command-line get {
+        { [ dup empty? ] [ drop "world" ] }
+        { [ dup first "--name" = not ] [ drop "world" ] }
+        [ second ]
+    } cond greet ;
+
+MAIN: main
diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor
new file mode 100644
index 000000000000..bf256300c641
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor
@@ -0,0 +1,7 @@
+! SPDX-License-Identifier: 0BSD
+USING: io namespaces sequences ;
+
+IN: hello
+
+: greet ( name -- )
+    "Hello, " prepend print ;
diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
index 5f8e4ff37020..80d3def2df04 100644
--- a/pkgs/development/compilers/factor-lang/wrapper.nix
+++ b/pkgs/development/compilers/factor-lang/wrapper.nix
@@ -2,6 +2,9 @@
   lib,
   stdenv,
   makeWrapper,
+  runCommandLocal,
+  buildFactorApplication,
+  buildFactorVocab,
   buildEnv,
   copyDesktopItems,
   makeDesktopItem,
@@ -220,6 +223,16 @@ stdenv.mkDerivation (finalAttrs: {
       extraVocabs
       vocabTree
       ;
+    tests = {
+      hello-world = import ./test/hello-world {
+        inherit
+          lib
+          runCommandLocal
+          buildFactorApplication
+          buildFactorVocab
+          ;
+      };
+    };
   };
 
   meta = factor-unwrapped.meta // {
