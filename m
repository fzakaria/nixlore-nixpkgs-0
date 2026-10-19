From: "hectorgray" <194114763+hectorgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: add writeRscript(Bin)
Date: Mon, 19 Oct 2026 01:36:52 +0000
Message-ID: <575815.patch.93d87b936804@nixpkgs.nixlore.dev>
In-Reply-To: <575815@nixpkgs.nixlore.dev>
References: <575815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575815/commits/93d87b936804a576e6da8a15bc88c3c4403fc9f2
X-GitHub-Login: hectorgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 71 ++++++++++++++++++++++++++
 pkgs/build-support/writers/test.nix    | 20 ++++++++
 2 files changed, 91 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index ac9c23ae77b7..a0cff4ab049b 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1363,4 +1363,75 @@ rec {
   writeFSharp = makeFSharpWriter { };
 
   writeFSharpBin = name: writeFSharp "/bin/${name}";
+
+  /**
+    Creates an executable R script.
+
+    # Inputs
+
+    `name` (String)
+    : Name of or path to the script, as in `makeScriptWriter`.
+
+    `config` (AttrSet)
+    : `libraries` (List of packages, Default: [])
+      : R packages available to the script.
+    : `options` (List of strings, Default: [])
+      : Additional command-line options passed to Rscript.
+    : `doCheck` (Boolean, Default: true)
+      : Whether to check the script with jarl.
+
+    Other attributes are passed to `makeScriptWriter`.
+
+    `content` (String or Path)
+    : Script source or a file containing it.
+
+    # Examples
+
+    :::{.example}
+    ## `pkgs.writers.writeRscript` usage example
+
+    ```nix
+    writeRscript "example" { libraries = [ pkgs.rPackages.jsonlite ]; } ''
+      message <- jsonlite::fromJSON('{"text":"Hello!"}')
+      cat(message$text)
+    ''
+    ```
+
+    :::
+  */
+  writeRscript =
+    name:
+    args@{
+      libraries ? [ ],
+      options ? [ ],
+      doCheck ? true,
+      ...
+    }:
+    let
+      R = pkgs.rWrapper.override { packages = libraries; };
+      rest = (
+        removeAttrs args [
+          "libraries"
+          "options"
+          "doCheck"
+        ]
+      );
+
+      rCheck = writeDash "rCheck" /* sh */ ''
+        exec ${buildPackages.jarl}/bin/jarl check "$1"
+      '';
+    in
+    makeScriptWriter (
+      rest
+      // {
+        interpreter = toString ([ "${R}/bin/Rscript" ] ++ options);
+        check = if doCheck then rCheck else "";
+      }
+    ) name;
+
+  /**
+    Takes the same arguments as `writeRscript`, but creates the script
+    at `$out/bin/<name>` (like `writeScriptBin`).
+  */
+  writeRscriptBin = name: writeRscript "/bin/${name}";
 }
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 7ec0d359719d..91dd57a23763 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -6,6 +6,7 @@
   katex,
   perlPackages,
   python3Packages,
+  rPackages,
   runCommand,
   testers,
   writers,
@@ -44,6 +45,8 @@ let
     writePyPy3
     writePython3
     writePython3Bin
+    writeRscript
+    writeRscriptBin
     writeRuby
     writeRust
     writeRustBin
@@ -178,6 +181,12 @@ recurseIntoAttrs {
       ''
     );
 
+    rscript = expectSuccessBin (
+      writeRscriptBin "test-writers-rscript-bin" { } /* R */ ''
+        cat("success")
+      ''
+    );
+
     # Commented out because of this issue: https://github.com/NixOS/nixpkgs/issues/39356
 
     #pypy2 = expectSuccessBin (writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''
@@ -367,6 +376,17 @@ recurseIntoAttrs {
       ''
     );
 
+    rscript = expectSuccess (
+      writeRscript "test-writers-rscript"
+        {
+          libraries = [ rPackages.jsonlite ];
+        }
+        /* R */ ''
+          result <- jsonlite::fromJSON('{"message":"success"}')
+          cat(result$message)
+        ''
+    );
+
     # Commented out because of this issue: https://github.com/NixOS/nixpkgs/issues/39356
 
     #pypy2 = expectSuccessBin (writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''
