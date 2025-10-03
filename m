From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/stdenv: Fix and improve propagated dependency example
Date: Fri, 03 Oct 2025 10:36:43 +0000
Message-ID: <448196.patch.392cf3b44eff@nixpkgs.nixlore.dev>
In-Reply-To: <448196@nixpkgs.nixlore.dev>
References: <448196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448196/commits/392cf3b44eff81a47f0a795e897e23da32aab864
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old example was wrong and only worked because `strictDeps` was not
enabled, `hello` was actually going to `buildInputs`.
---
 doc/stdenv/stdenv.chapter.md | 39 +++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 24536c35b2c3..e26da1920cf4 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -303,23 +303,44 @@ This can lead to conflicting dependencies that cannot easily be resolved.
 ```nix
 with import <nixpkgs> { };
 let
-  bar = stdenv.mkDerivation {
-    name = "bar";
+  fake-lib = stdenv.mkDerivation {
+    name = "fake-lib";
+    strictDeps = true;
     dontUnpack = true;
-    # `hello` is also made available to dependents, such as `foo`
-    propagatedBuildInputs = [ hello ];
+    # If `fake-lib` goes in `buildInputs` then `propagatedNativeBuildInputs` should be used to have `hello` in `$PATH`
+    propagatedNativeBuildInputs = [ hello ];
     postInstall = "mkdir $out";
   };
-  foo = stdenv.mkDerivation {
-    name = "foo";
+  build-that-uses-fake-lib = stdenv.mkDerivation {
+    name = "program-that-uses-fake-lib";
+    strictDeps = true;
     dontUnpack = true;
-    # `bar` is a direct dependency, which implicitly includes the propagated `hello`
-    buildInputs = [ bar ];
+    # `fake-lib` is a direct dependency, which implicitly includes the propagated `hello`
+    buildInputs = [ fake-lib ];
     # The `hello` binary is available!
     postInstall = "hello > $out";
   };
+
+  fake-program = stdenv.mkDerivation {
+    name = "fake-program";
+    strictDeps = true;
+    dontUnpack = true;
+    # If `fake-program` goes in `nativeBuildInputs` then `propagatedBuildInputs` should be used to have `hello` in `$PATH`
+    # If `hello` is in `propagatedNativeBuildInputs` and `fake-program` is in `nativeBuildInputs` then `hello` will NOT be in `$PATH`
+    propagatedBuildInputs = [ hello ];
+    postInstall = "mkdir $out";
+  };
+  build-that-uses-fake-program = stdenv.mkDerivation {
+    name = "program-that-uses-fake-program";
+    strictDeps = true;
+    dontUnpack = true;
+    nativeBuildInputs = [ fake-program ];
+    postInstall = "hello > $out";
+  };
 in
-foo
+{
+  inherit build-that-uses-fake-lib build-that-uses-fake-program;
+}
 ```
 :::
 
