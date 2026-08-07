From: "Emily Strunz" <e.strunz@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] generic-stack-builder: test case for simple stack project
Date: Fri, 07 Aug 2026 21:55:36 +0000
Message-ID: <550320.patch.c9e53d064fa9@nixpkgs.nixlore.dev>
In-Reply-To: <550320@nixpkgs.nixlore.dev>
References: <550320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550320/commits/c9e53d064fa94e61727575af5ff4636c4321c6c9
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/haskell/default.nix             |  1 +
 pkgs/test/haskell/stack/default.nix       | 18 ++++++++++++++++++
 pkgs/test/haskell/stack/local/.gitignore  |  1 +
 pkgs/test/haskell/stack/local/Setup.hs    |  2 ++
 pkgs/test/haskell/stack/local/app/Main.hs |  5 +++++
 pkgs/test/haskell/stack/local/local.cabal | 12 ++++++++++++
 pkgs/test/haskell/stack/local/stack.yaml  |  5 +++++
 7 files changed, 44 insertions(+)
 create mode 100644 pkgs/test/haskell/stack/default.nix
 create mode 100644 pkgs/test/haskell/stack/local/.gitignore
 create mode 100644 pkgs/test/haskell/stack/local/Setup.hs
 create mode 100644 pkgs/test/haskell/stack/local/app/Main.hs
 create mode 100644 pkgs/test/haskell/stack/local/local.cabal
 create mode 100644 pkgs/test/haskell/stack/local/stack.yaml

diff --git a/pkgs/test/haskell/default.nix b/pkgs/test/haskell/default.nix
index 6be941c5f9e9..89222f35656c 100644
--- a/pkgs/test/haskell/default.nix
+++ b/pkgs/test/haskell/default.nix
@@ -2,6 +2,7 @@
 
 lib.recurseIntoAttrs {
   cabalSdist = callPackage ./cabalSdist { };
+  stack = callPackage ./stack { };
   documentationTarball = callPackage ./documentationTarball { };
   env = callPackage ./env { };
   ghcWithPackages = callPackage ./ghcWithPackages { };
diff --git a/pkgs/test/haskell/stack/default.nix b/pkgs/test/haskell/stack/default.nix
new file mode 100644
index 000000000000..1d4a12ce52a8
--- /dev/null
+++ b/pkgs/test/haskell/stack/default.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  haskell,
+}:
+
+lib.recurseIntoAttrs {
+  simpleStackProject = haskell.lib.buildStackProject {
+    pname = "stack-test-simple-project";
+    version = "0.1.0.0";
+    src = ./local;
+
+    meta = {
+      description = "Nixpkgs stack test case";
+      license = lib.licenses.mit;
+      mainProgram = "local";
+    };
+  };
+}
diff --git a/pkgs/test/haskell/stack/local/.gitignore b/pkgs/test/haskell/stack/local/.gitignore
new file mode 100644
index 000000000000..3a5b47571f0b
--- /dev/null
+++ b/pkgs/test/haskell/stack/local/.gitignore
@@ -0,0 +1 @@
+.stack-work/
diff --git a/pkgs/test/haskell/stack/local/Setup.hs b/pkgs/test/haskell/stack/local/Setup.hs
new file mode 100644
index 000000000000..9a994af677b0
--- /dev/null
+++ b/pkgs/test/haskell/stack/local/Setup.hs
@@ -0,0 +1,2 @@
+import Distribution.Simple
+main = defaultMain
diff --git a/pkgs/test/haskell/stack/local/app/Main.hs b/pkgs/test/haskell/stack/local/app/Main.hs
new file mode 100644
index 000000000000..32c6734990f5
--- /dev/null
+++ b/pkgs/test/haskell/stack/local/app/Main.hs
@@ -0,0 +1,5 @@
+module Main (main) where
+
+main :: IO ()
+main = do
+  putStrLn "hello world"
diff --git a/pkgs/test/haskell/stack/local/local.cabal b/pkgs/test/haskell/stack/local/local.cabal
new file mode 100644
index 000000000000..ef2ed764e5f7
--- /dev/null
+++ b/pkgs/test/haskell/stack/local/local.cabal
@@ -0,0 +1,12 @@
+cabal-version:      2.4
+name:               local
+version:            0.1.0.0
+
+synopsis: Nixpkgs test case
+license:  MIT
+
+executable local
+    main-is:          Main.hs
+    build-depends:    base
+    hs-source-dirs:   app
+    default-language: Haskell2010
diff --git a/pkgs/test/haskell/stack/local/stack.yaml b/pkgs/test/haskell/stack/local/stack.yaml
new file mode 100644
index 000000000000..b9eba7b2038c
--- /dev/null
+++ b/pkgs/test/haskell/stack/local/stack.yaml
@@ -0,0 +1,5 @@
+snapshot: ghc-9.10.3
+packages:
+  - .
+nix:
+  enable: true
