From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_8: add test for linux-sandbox spawn strategy
Date: Tue, 18 Nov 2025 19:53:06 +0000
Message-ID: <462983.patch.6d0fba04c590@nixpkgs.nixlore.dev>
In-Reply-To: <462983@nixpkgs.nixlore.dev>
References: <462983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462983/commits/6d0fba04c59039cd21dd64ef0d012961c099ad0e
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bazel is probing `/bin/true` to check if given sandbox strategy
works, it fails on NixOS and bazel will select weaker sandbox (or fail
the build if requested to use sandbox via `--spawn_strategy=linux-sandbox`)

The test is just taking `examples.cpp` and building it with
`--spawn_strategy=linux-sandbox` argument on Linux platforms.

https://github.com/NixOS/nixpkgs/pull/461754 has a patch to fix this,
verified that currently test fails and with a patch it passes.
---
 pkgs/by-name/ba/bazel_8/examples.nix | 67 +++++++++++++++-------------
 pkgs/by-name/ba/bazel_8/package.nix  | 15 +++++--
 2 files changed, 49 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_8/examples.nix b/pkgs/by-name/ba/bazel_8/examples.nix
index d859784b4714..e20904b7eb58 100644
--- a/pkgs/by-name/ba/bazel_8/examples.nix
+++ b/pkgs/by-name/ba/bazel_8/examples.nix
@@ -24,7 +24,7 @@ let
     sha256 = "sha256-NQqXsmX7hyTqLINkz1rnavx15jQTdIKpotw42rGc5mc=";
   };
 in
-{
+rec {
   java = bazelPackage {
     inherit src registry;
     sourceRoot = "source/java-tutorial";
@@ -56,36 +56,43 @@ in
       outputHashAlgo = "sha256";
     };
   };
-  cpp = bazelPackage {
-    inherit src registry;
-    sourceRoot = "source/cpp-tutorial/stage3";
-    name = "cpp-tutorial";
-    targets = [ "//main:hello-world" ];
-    bazel = bazel_8;
-    installPhase = ''
-      mkdir $out
-      cp bazel-bin/main/hello-world $out/
-    '';
-    nativeBuildInputs = lib.optional (stdenv.hostPlatform.isDarwin) cctools;
-    commandArgs = lib.optionals (stdenv.hostPlatform.isDarwin) [
-      "--host_cxxopt=-xc++"
-      "--cxxopt=-xc++"
-    ];
-    env = {
-      USE_BAZEL_VERSION = bazel_8.version;
+  mk_cpp =
+    extra_args:
+    bazelPackage {
+      inherit src registry;
+      sourceRoot = "source/cpp-tutorial/stage3";
+      name = "cpp-tutorial";
+      targets = [ "//main:hello-world" ];
+      bazel = bazel_8;
+      installPhase = ''
+        mkdir $out
+        cp bazel-bin/main/hello-world $out/
+      '';
+      nativeBuildInputs = lib.optional (stdenv.hostPlatform.isDarwin) cctools;
+      commandArgs =
+        lib.optionals (stdenv.hostPlatform.isDarwin) [
+          "--host_cxxopt=-xc++"
+          "--cxxopt=-xc++"
+        ]
+        ++ extra_args;
+      env = {
+        USE_BAZEL_VERSION = bazel_8.version;
+      };
+      bazelRepoCacheFOD = {
+        outputHash =
+          {
+            aarch64-darwin = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
+            aarch64-linux = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
+            x86_64-darwin = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
+            x86_64-linux = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
+          }
+          .${stdenv.hostPlatform.system};
+        outputHashAlgo = "sha256";
+      };
     };
-    bazelRepoCacheFOD = {
-      outputHash =
-        {
-          aarch64-darwin = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
-          aarch64-linux = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
-          x86_64-darwin = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
-          x86_64-linux = "sha256-l6qJU0zGIKl12TYYsG5b+upswUA0hGE+VtQ9QnKpBh8=";
-        }
-        .${stdenv.hostPlatform.system};
-      outputHashAlgo = "sha256";
-    };
-  };
+  cpp = mk_cpp [ ];
+  cpp_with_linux_sandbox =
+    if stdenv.hostPlatform.isLinux then (mk_cpp [ "--spawn_strategy=linux-sandbox" ]) else { };
   rust = bazelPackage {
     inherit src registry;
     sourceRoot = "source/rust-examples/01-hello-world";
diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
index 18cbc6cd3190..a6e87822b53c 100644
--- a/pkgs/by-name/ba/bazel_8/package.nix
+++ b/pkgs/by-name/ba/bazel_8/package.nix
@@ -336,8 +336,17 @@ stdenv.mkDerivation rec {
   stripExclude = [ "bin/.bazel-${version}-*-wrapped" ];
 
   passthru = {
-    tests = {
-      inherit (callPackage ./examples.nix { }) cpp java rust;
-    };
+    tests =
+      let
+        examples = callPackage ./examples.nix { };
+      in
+      {
+        inherit (examples)
+          cpp
+          java
+          rust
+          cpp_with_linux_sandbox
+          ;
+      };
   };
 }
