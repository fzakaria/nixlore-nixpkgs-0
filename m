From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] factor: add hello-world test
Date: Wed, 20 May 2026 08:15:14 +0000
Message-ID: <522173.patch.aab43c51c765@nixpkgs.nixlore.dev>
In-Reply-To: <522173@nixpkgs.nixlore.dev>
References: <522173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522173/commits/aab43c51c7654a09b26457e72386dfe80abb7b4d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../factor-lang/test/hello-world/default.nix  | 33 +++++++++++++++++++
 .../test/hello-world/extra/hello/author.txt   |  1 +
 .../test/hello-world/extra/hello/hello.factor | 16 +++++++++
 .../compilers/factor-lang/wrapper.nix         |  7 ++++
 pkgs/top-level/factor-packages.nix            |  7 +++-
 5 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/default.nix
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/author.txt
 create mode 100644 pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor

diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/default.nix b/pkgs/development/compilers/factor-lang/test/hello-world/default.nix
new file mode 100644
index 000000000000..fe9d047af18b
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/default.nix
@@ -0,0 +1,33 @@
+# Builds a basic hello-world Factor application using buildFactorApplication &
+# verifies source-to-binary that the resulting app prints "Hello, $NAME"
+# depending on `--name` flag.
+{
+  lib,
+  runCommandLocal,
+  buildFactorApplication,
+}:
+
+let
+  app = buildFactorApplication {
+    pname = "hello";
+    version = "test";
+    src = ./extra;
+    vocabName = "hello";
+
+    doInstallCheck = true;
+    installCheckPhase = "";
+  };
+in
+runCommandLocal "assert-factor-hello-world"
+  {
+    env.expected = "Hello, Nixpkgs";
+  }
+  ''
+    echo "App path: ${app}" >&2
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
diff --git a/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor
new file mode 100644
index 000000000000..e0296734ca11
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/test/hello-world/extra/hello/hello.factor
@@ -0,0 +1,16 @@
+! SPDX-License-Identifier: 0BSD
+USING: command-line combinators io kernel namespaces sequences ;
+
+IN: hello
+
+: greet ( name -- )
+    "Hello, " prepend print ;
+
+: main ( -- )
+    command-line get {
+        { [ dup empty? ] [ drop "world" ] }
+        { [ dup first "--name" = not ] [ drop "world" ] }
+        [ second ]
+    } cond greet ;
+
+MAIN: main
diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
index 5f8e4ff37020..5c4c4a9b1548 100644
--- a/pkgs/development/compilers/factor-lang/wrapper.nix
+++ b/pkgs/development/compilers/factor-lang/wrapper.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   makeWrapper,
+  runCommandLocal,
+  buildFactorApplication,
   buildEnv,
   copyDesktopItems,
   makeDesktopItem,
@@ -220,6 +222,11 @@ stdenv.mkDerivation (finalAttrs: {
       extraVocabs
       vocabTree
       ;
+    tests = {
+      hello-world = import ./test/hello-world {
+        inherit lib runCommandLocal buildFactorApplication;
+      };
+    };
   };
 
   meta = factor-unwrapped.meta // {
diff --git a/pkgs/top-level/factor-packages.nix b/pkgs/top-level/factor-packages.nix
index 1da43653ba35..fb5b44468553 100644
--- a/pkgs/top-level/factor-packages.nix
+++ b/pkgs/top-level/factor-packages.nix
@@ -20,15 +20,20 @@ let
 
       inherit factor-unwrapped;
 
-      factor-lang = callPackage ../development/compilers/factor-lang/wrapper.nix { };
+      factor-lang = callPackage ../development/compilers/factor-lang/wrapper.nix {
+        inherit (self) buildFactorApplication;
+      };
       factor-no-gui = callPackage ../development/compilers/factor-lang/wrapper.nix {
+        inherit (self) buildFactorApplication;
         guiSupport = false;
       };
       factor-minimal = callPackage ../development/compilers/factor-lang/wrapper.nix {
+        inherit (self) buildFactorApplication;
         enableDefaults = false;
         guiSupport = false;
       };
       factor-minimal-gui = callPackage ../development/compilers/factor-lang/wrapper.nix {
+        inherit (self) buildFactorApplication;
         enableDefaults = false;
       };
 
