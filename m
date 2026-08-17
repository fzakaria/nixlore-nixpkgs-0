From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compressDrv: remove larger compressed sidecars
Date: Mon, 17 Aug 2026 13:22:35 +0000
Message-ID: <553656.patch.f09c19d9d1f5@nixpkgs.nixlore.dev>
In-Reply-To: <553656@nixpkgs.nixlore.dev>
References: <553656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553656/commits/f09c19d9d1f566541a65cfeb975057cbe6e640de
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some files are trivial and not worth compressing; some files compress
worse, even if they have a compatible extension. Add an option
`removeIfSmaller` to remove them.

Also fix a bug where the `zst` extension was incorrectl in
`compressDrvWeb`. It was harmless before, but breaks `removeIfSmaller`.
---
 doc/release-notes/rl-2611.section.md        |  2 +
 pkgs/build-support/compress-drv/default.nix | 28 +++++++++++---
 pkgs/build-support/compress-drv/test.nix    | 42 +++++++++++++++++++--
 pkgs/build-support/compress-drv/web.nix     | 19 ++++++++--
 4 files changed, 78 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1b408361c13f..cd71ecd9a3e7 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -505,6 +505,8 @@
 
 - `opentelemetry-cpp` has been changed to use the C++20 ABI by default. If C++20 is too new for a downstream package, override `cxxStandard = null` for the old behaviour.
 
+- `compressDrv` and `compressDrvWeb` get a new argument `removeIfSmaller`: retain only the compressed sidecars that are smaller than their source files. Defaults to `false`.
+
 - Emacs loads the `early-default` library after `early-init.el`.
   Users can add `early-init.el` via `emacs.pkgs.withPackages`
   by packaging `early-init.el` into a library named `early-default`.
diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
index 97f72d4fa396..a84368435253 100644
--- a/pkgs/build-support/compress-drv/default.nix
+++ b/pkgs/build-support/compress-drv/default.nix
@@ -13,15 +13,23 @@
 
   : Extra command line parameters to pass to the find command.
     This can be used to exclude certain files.
-    For example: `-not -iregex ".*(\/apps\/.*\/l10n\/).*"`
+    For example:
+      - exclude l10n directories under apps: `-not -iregex ".*(\/apps\/.*\/l10n\/).*"`
+      - skip files of 256 bytes or less: `-size +256c`
+
+  `removeIfSmaller` (Boolean; optional)
+
+  : Remove compressed sidecars that are not smaller than their source files.
+    Defaults to `false`.
 
   `compressors` ( { ${fileExtension} :: String })
 
   : Map a desired extension (e.g. `gz`) to a compress program.
 
     The compressor program that will be executed to get the `COMPRESSOR` extension.
-    The program should have a single " {}", which will be the replaced with the
-    target filename.
+    The extension must be the one the program appends to its output file.
+    The program should have a single `{}`, which will be replaced with the
+    target filename. Do not quote `{}`.
 
     Compressor must:
 
@@ -31,7 +39,7 @@
   # Type
 
   ```
-  compressDrv :: Derivation -> { formats :: [String]; compressors :: { ${fileExtension} :: String; } } -> Derivation
+  compressDrv :: Derivation -> { formats :: [String]; compressors :: { ${fileExtension} :: String; }; extraFindOperands :: String; removeIfSmaller :: Bool; } -> Derivation
   ```
 
   # Examples
@@ -57,6 +65,7 @@ drv:
   formats,
   compressors,
   extraFindOperands ? "",
+  removeIfSmaller ? false,
 }:
 let
   validProg =
@@ -70,7 +79,16 @@ let
     assert validProg ext prog;
     ''
       find -L $out -type f -regextype posix-extended -iregex '.*\.(${formatsPipe})' ${extraFindOperands} -print0 \
-        | xargs -0 -P$NIX_BUILD_CORES -I{} ${prog}
+        | xargs -0 -P$NIX_BUILD_CORES ${
+          if !removeIfSmaller then
+            "-I{} ${prog}"
+          else
+            "-n1 sh -c ${lib.escapeShellArg ''
+              set -e
+              ${lib.replaceStrings [ "{}" ] [ ''"$1"'' ] prog}
+              [ "$(stat -L -c%s "$1.${ext}")" -lt "$(stat -L -c%s "$1")" ] || rm "$1.${ext}"
+            ''} _"
+        }
     '';
   formatsPipe = lib.concatStringsSep "|" formats;
 in
diff --git a/pkgs/build-support/compress-drv/test.nix b/pkgs/build-support/compress-drv/test.nix
index 74cc8c4b463b..e33cbe337d18 100644
--- a/pkgs/build-support/compress-drv/test.nix
+++ b/pkgs/build-support/compress-drv/test.nix
@@ -2,18 +2,39 @@
   gzip,
   runCommand,
   compressDrv,
+  compressDrvWeb,
+  testers,
 }:
 let
   example = runCommand "sample-drv" { } ''
     mkdir $out
-    echo 42 > $out/1.txt
-    echo 43 > $out/1.md
+    printf '42\n%.0s' {1..1000} > $out/1.txt
+    printf '43\n%.0s' {1..1000} > $out/1.md
     touch $out/2.png
+    echo 42 > $out/tiny.txt
+    touch $out/'" '.txt # filenames must not be eval'ed or split by a shell
   '';
-  drv = compressDrv example {
+  compressTxtArgs = {
     formats = [ "txt" ];
     compressors.gz = "${gzip}/bin/gzip --force --keep --fast {}";
   };
+  drv = compressDrv example compressTxtArgs;
+  prunedDrv = compressDrv example {
+    formats = [ "txt" ];
+    removeIfSmaller = true;
+    compressors = compressTxtArgs.compressors // {
+      same = "sh -c 'cp -L \"$0\" \"$0.same\"' {}";
+    };
+  };
+  webDrv = compressDrvWeb example { };
+  webPrunedDrv = compressDrvWeb example { removeIfSmaller = true; };
+  noSidecar = testers.testBuildFailure (
+    compressDrv example {
+      formats = [ "txt" ];
+      removeIfSmaller = true;
+      compressors.none = "true {}";
+    }
+  );
   wrapped = compressDrv drv {
     formats = [ "md" ];
     compressors.gz = "${gzip}/bin/gzip --force --keep --fast {}";
@@ -28,7 +49,20 @@ runCommand "test-compressDrv" { } ''
   cmp ${drv}/1.txt <(${gzip}/bin/zcat ${drv}/1.txt.gz)
 
   test -h ${drv}/2.png
-  test ! -a ${drv}/2.png.gz
+  test ! -e ${drv}/2.png.gz
+
+  test -h ${drv}/tiny.txt
+  test "$(stat -c%s ${drv}/tiny.txt.gz)" -ge "$(stat -L -c%s ${drv}/tiny.txt)"
+  cmp ${drv}/tiny.txt <(${gzip}/bin/zcat ${drv}/tiny.txt.gz)
+
+  cmp ${drv}/1.txt <(${gzip}/bin/zcat ${prunedDrv}/1.txt.gz)
+  test -h ${prunedDrv}/tiny.txt
+  test ! -e ${prunedDrv}/tiny.txt.gz
+  test ! -e ${prunedDrv}/1.txt.same
+  test -f ${webDrv}/tiny.txt.zst
+  test -f ${webPrunedDrv}/1.txt.zst
+  test ! -e ${webPrunedDrv}/tiny.txt.zst
+  grep -q 'tiny.txt.none' ${noSidecar}/testBuildFailure.log
 
   # compressDrv always points to the final file, no matter how many times
   # it's been wrapped
diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
index 916409faac4f..383842202a01 100644
--- a/pkgs/build-support/compress-drv/web.nix
+++ b/pkgs/build-support/compress-drv/web.nix
@@ -23,6 +23,10 @@
 
   : See compressDrv for details.
 
+  `removeIfSmaller` (Boolean; optional)
+
+  : See compressDrv for details.
+
   `extraFormats` ([String])
 
   : Extra extensions to compress in addition to `formats`.
@@ -34,7 +38,7 @@
   # Type
 
   ```
-  compressDrvWeb :: Derivation -> { formats :: [String]; extraFormats :: [String]; compressors :: { ${fileExtension} :: String; } } -> Derivation
+  compressDrvWeb :: Derivation -> { formats :: [String]; extraFormats :: [String]; compressors :: { ${fileExtension} :: String; }; extraFindOperands :: String; removeIfSmaller :: Bool; } -> Derivation
   ```
 
   # Examples
@@ -68,18 +72,24 @@
   ├── index.2fd01148.js.map -> /nix/store/2wn1qbk8gp4y2m8xvafxv1b2dcdqj8fz-gamja-1.0.0-beta.9/index.2fd01148.js.map
   ├── index.2fd01148.js.map.br
   ├── index.2fd01148.js.map.gz
+  ├── index.2fd01148.js.map.zst
+  ├── index.2fd01148.js.zst
   ├── index.37aa9a8a.css -> /nix/store/2wn1qbk8gp4y2m8xvafxv1b2dcdqj8fz-gamja-1.0.0-beta.9/index.37aa9a8a.css
   ├── index.37aa9a8a.css.br
   ├── index.37aa9a8a.css.gz
   ├── index.37aa9a8a.css.map -> /nix/store/2wn1qbk8gp4y2m8xvafxv1b2dcdqj8fz-gamja-1.0.0-beta.9/index.37aa9a8a.css.map
   ├── index.37aa9a8a.css.map.br
   ├── index.37aa9a8a.css.map.gz
+  ├── index.37aa9a8a.css.map.zst
+  ├── index.37aa9a8a.css.zst
   ├── index.html -> /nix/store/2wn1qbk8gp4y2m8xvafxv1b2dcdqj8fz-gamja-1.0.0-beta.9/index.html
   ├── index.html.br
   ├── index.html.gz
+  ├── index.html.zst
   ├── manifest.webmanifest -> /nix/store/2wn1qbk8gp4y2m8xvafxv1b2dcdqj8fz-gamja-1.0.0-beta.9/manifest.webmanifest
   ├── manifest.webmanifest.br
-  └── manifest.webmanifest.gz
+  ├── manifest.webmanifest.gz
+  └── manifest.webmanifest.zst
   ```
 
   When the `-compressed` derivation is passed to a properly configured web server,
@@ -134,12 +144,13 @@ drv:
     # --force is required to not fail on symlinks
     # for details on the compression level see
     # https://github.com/NixOS/nixpkgs/pull/332752#issuecomment-2275110390
-    zstd = "${lib.getExe zstd} --force --keep --quiet -19 {}";
+    zst = "${lib.getExe zstd} --force --keep --quiet -19 {}";
   },
   extraFindOperands ? "",
+  removeIfSmaller ? false,
 }:
 compressDrv drv {
   formats = formats ++ extraFormats;
   compressors = compressors;
-  inherit extraFindOperands;
+  inherit extraFindOperands removeIfSmaller;
 }
