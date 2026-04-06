From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] tests.gcc: add simple sanity checks for gccrs, ga68, gcobol
Date: Mon, 06 Apr 2026 22:47:00 +0000
Message-ID: <507407.patch.403602fe6502@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/403602fe6502dba3cc58f4f4b3f3739a5d590446
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix     |  2 +
 pkgs/test/gcc/default.nix | 80 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/test/gcc/default.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 63e8e2b32aae..e301a75bc490 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -114,6 +114,8 @@ in
   stdenv-inputs = callPackage ./stdenv-inputs { };
   stdenv = recurseIntoAttrs (callPackage ./stdenv { });
 
+  gcc = recurseIntoAttrs (callPackage ./gcc { });
+
   hardeningFlags = recurseIntoAttrs (callPackage ./cc-wrapper/hardening.nix { });
   hardeningFlags-gcc = recurseIntoAttrs (
     callPackage ./cc-wrapper/hardening.nix {
diff --git a/pkgs/test/gcc/default.nix b/pkgs/test/gcc/default.nix
new file mode 100644
index 000000000000..707220050b81
--- /dev/null
+++ b/pkgs/test/gcc/default.nix
@@ -0,0 +1,80 @@
+{
+  gccrs,
+  gcobol,
+  ga68,
+  runCommand,
+  lib,
+}:
+
+let
+  # Compile source file and check that output is "Hello World!"
+  testHelloWorld =
+    {
+      compiler,
+      ext,
+      code,
+    }:
+    runCommand "test-hello-world-${compiler.name}"
+      {
+        nativeBuildInputs = [ compiler ];
+        inherit code ext;
+        passAsFile = [ "code" ];
+      }
+      ''
+        mv $codePath "hello.$ext"
+        ${lib.getExe compiler} -o hello "hello.$ext"
+
+        [[ $(./hello | tee /dev/stderr) = $'Hello World!' ]]
+        touch $out
+      '';
+in
+{
+  gcobol-hello-world = testHelloWorld {
+    compiler = gcobol;
+    ext = "cbl";
+    code = ''
+      *> A SIMPLE HELLO WORLD PROGRAM
+       IDENTIFICATION DIVISION.
+       PROGRAM-ID. hello.
+       PROCEDURE DIVISION.
+           DISPLAY "Hello World!".
+           STOP RUN.
+    '';
+  };
+
+  ga68-hello-world = testHelloWorld {
+    compiler = ga68;
+    ext = "a68";
+    code = ''
+      begin
+        puts ("Hello World!'n")
+      end
+    '';
+  };
+
+  gccrs-exit-code =
+    runCommand "test-${gccrs.name}"
+      {
+        env.GCCRS_INCOMPLETE_AND_EXPERIMENTAL_COMPILER_DO_NOT_USE = "1";
+        nativeBuildInputs = [ gccrs ];
+        code = ''
+          fn main() -> isize {
+              let v: isize = 1 + 1;
+              return v;
+          }
+        '';
+        passAsFile = [ "code" ];
+      }
+      ''
+        mv $codePath exit2.rs
+        ${lib.getExe gccrs} -o exit2 exit2.rs
+
+        set +e
+        ./exit2; status=$?
+        set -e
+
+        echo "expected 2, got $status"
+        (( $status == 2 ))
+        touch $out
+      '';
+}
