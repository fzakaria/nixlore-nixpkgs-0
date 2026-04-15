From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helix: add withGrammars selector and make helix-unwrapped an alias
Date: Wed, 15 Apr 2026 15:58:35 +0000
Message-ID: <510335.patch.e3cb2170e153@nixpkgs.nixlore.dev>
In-Reply-To: <510335@nixpkgs.nixlore.dev>
References: <510335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510335/commits/e3cb2170e153df92ed29f8b8b832cbe14b347d99
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../helix-unwrapped/mdbook-0.5-support.patch  |  14 --
 pkgs/by-name/he/helix-unwrapped/package.nix   |  92 +--------
 .../by-name/he/helix/mdbook-0.5-support.patch |  14 ++
 pkgs/by-name/he/helix/package.nix             | 188 +++++++++++++-----
 pkgs/by-name/he/helix/update.sh               |   4 +-
 5 files changed, 161 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch
 create mode 100644 pkgs/by-name/he/helix/mdbook-0.5-support.patch

diff --git a/pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch b/pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch
deleted file mode 100644
index 11591af15937..000000000000
--- a/pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/helix-term/src/commands.rs
-+++ b/helix-term/src/commands.rs
-@@ -424,9 +424,9 @@ impl MappableCommand {
-         add_newline_below, "Add newline below",
-         goto_type_definition, "Goto type definition",
-         goto_implementation, "Goto implementation",
--        goto_file_start, "Goto line number <n> else file start",
-+        goto_file_start, "Goto line number &lt;n&gt; else file start",
-         goto_file_end, "Goto file end",
--        extend_to_file_start, "Extend to line number<n> else file start",
-+        extend_to_file_start, "Extend to line number &lt;n&gt; else file start",
-         extend_to_file_end, "Extend to file end",
-         goto_file, "Goto files/URLs in selections",
-         goto_file_hsplit, "Goto files in selections (hsplit)",
diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
index 5b520dc6bbfd..4516a38c5efc 100644
--- a/pkgs/by-name/he/helix-unwrapped/package.nix
+++ b/pkgs/by-name/he/helix-unwrapped/package.nix
@@ -1,91 +1,3 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  runCommand,
-  installShellFiles,
-  mdbook,
-  versionCheckHook,
-}:
+{ helix }:
 
-rustPlatform.buildRustPackage (
-  finalAttrs:
-  let
-    defaultRuntimeDir = runCommand "helix-default-runtime" { } ''
-      cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
-      rm -rf $out/grammars $out/queries
-    '';
-  in
-  {
-    pname = "helix-unwrapped";
-    version = "25.07.1";
-
-    outputs = [
-      "out"
-      "doc"
-    ];
-
-    src = fetchFromGitHub {
-      owner = "helix-editor";
-      repo = "helix";
-      tag = finalAttrs.version;
-      hash = "sha256-RFSzGAcB0mMg/02ykYfTWXzQjLFu2CJ4BkS5HZ/6pBo=";
-    };
-
-    cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
-
-    patches = [
-      # Support mdbook 0.5.x: escape HTML tags in command descriptions
-      ./mdbook-0.5-support.patch
-    ];
-
-    postPatch = ''
-      # mdbook 0.5 uses asset hashing for CSS/JS files
-      # Remove custom theme to use default mdbook theme with correct asset references
-      rm -f book/theme/index.hbs
-    '';
-
-    nativeBuildInputs = [
-      installShellFiles
-      mdbook
-    ];
-
-    env = {
-      # disable fetching and building of tree-sitter grammars in the helix-term build.rs
-      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
-      HELIX_DEFAULT_RUNTIME = defaultRuntimeDir;
-    };
-
-    postBuild = ''
-      mdbook build book -d ../book-html
-    '';
-
-    postInstall = ''
-      installShellCompletion contrib/completion/hx.{bash,fish,zsh}
-      mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
-      cp contrib/Helix.desktop $out/share/applications/Helix.desktop
-      cp contrib/helix.png $out/share/icons/hicolor/256x256/apps/helix.png
-      mkdir -p $doc/share/doc
-      cp -r ../book-html $doc/share/doc/$name
-    '';
-
-    nativeInstallCheckInputs = [
-      versionCheckHook
-    ];
-    versionCheckProgram = "${placeholder "out"}/bin/hx";
-    doInstallCheck = true;
-
-    meta = {
-      description = "Post-modern modal text editor";
-      homepage = "https://helix-editor.com";
-      changelog = "https://github.com/helix-editor/helix/blob/${finalAttrs.version}/CHANGELOG.md";
-      license = lib.licenses.mpl20;
-      mainProgram = "hx";
-      maintainers = with lib.maintainers; [
-        aciceri
-        danth
-        yusdacra
-      ];
-    };
-  }
-)
+(helix.withGrammars (_: [ ])).overrideAttrs { strictDeps = true; }
diff --git a/pkgs/by-name/he/helix/mdbook-0.5-support.patch b/pkgs/by-name/he/helix/mdbook-0.5-support.patch
new file mode 100644
index 000000000000..11591af15937
--- /dev/null
+++ b/pkgs/by-name/he/helix/mdbook-0.5-support.patch
@@ -0,0 +1,14 @@
+--- a/helix-term/src/commands.rs
++++ b/helix-term/src/commands.rs
+@@ -424,9 +424,9 @@ impl MappableCommand {
+         add_newline_below, "Add newline below",
+         goto_type_definition, "Goto type definition",
+         goto_implementation, "Goto implementation",
+-        goto_file_start, "Goto line number <n> else file start",
++        goto_file_start, "Goto line number &lt;n&gt; else file start",
+         goto_file_end, "Goto file end",
+-        extend_to_file_start, "Extend to line number<n> else file start",
++        extend_to_file_start, "Extend to line number &lt;n&gt; else file start",
+         extend_to_file_end, "Extend to file end",
+         goto_file, "Goto files/URLs in selections",
+         goto_file_hsplit, "Goto files in selections (hsplit)",
diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 31cdf7cb13ab..fa1b7b410f4d 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -1,10 +1,14 @@
 {
   lib,
-  symlinkJoin,
+  rustPlatform,
+  fetchFromGitHub,
   runCommand,
+  installShellFiles,
   makeBinaryWrapper,
-  helix-unwrapped,
+  mdbook,
+  symlinkJoin,
   removeReferencesTo,
+  versionCheckHook,
   pkgs,
   tree-sitter,
   lockedGrammars ? lib.importJSON ./grammars.json,
@@ -37,7 +41,90 @@
     }
   ),
 }:
+
 let
+  helix-unwrapped = rustPlatform.buildRustPackage (
+    finalAttrs:
+    let
+      defaultRuntimeDir = runCommand "helix-default-runtime" { } ''
+        cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
+        rm -rf $out/grammars $out/queries
+      '';
+    in
+    {
+      pname = "helix-unwrapped";
+      version = "25.07.1";
+
+      outputs = [
+        "out"
+        "doc"
+      ];
+
+      src = fetchFromGitHub {
+        owner = "helix-editor";
+        repo = "helix";
+        tag = finalAttrs.version;
+        hash = "sha256-RFSzGAcB0mMg/02ykYfTWXzQjLFu2CJ4BkS5HZ/6pBo=";
+      };
+
+      cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
+
+      patches = [
+        # Support mdbook 0.5.x: escape HTML tags in command descriptions
+        ./mdbook-0.5-support.patch
+      ];
+
+      postPatch = ''
+        # mdbook 0.5 uses asset hashing for CSS/JS files
+        # Remove custom theme to use default mdbook theme with correct asset references
+        rm -f book/theme/index.hbs
+      '';
+
+      nativeBuildInputs = [
+        installShellFiles
+        mdbook
+      ];
+
+      env = {
+        # disable fetching and building of tree-sitter grammars in the helix-term build.rs
+        HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
+        HELIX_DEFAULT_RUNTIME = defaultRuntimeDir;
+      };
+
+      postBuild = ''
+        mdbook build book -d ../book-html
+      '';
+
+      postInstall = ''
+        installShellCompletion contrib/completion/hx.{bash,fish,zsh}
+        mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
+        cp contrib/Helix.desktop $out/share/applications/Helix.desktop
+        cp contrib/helix.png $out/share/icons/hicolor/256x256/apps/helix.png
+        mkdir -p $doc/share/doc
+        cp -r ../book-html $doc/share/doc/$name
+      '';
+
+      nativeInstallCheckInputs = [
+        versionCheckHook
+      ];
+      versionCheckProgram = "${placeholder "out"}/bin/hx";
+      doInstallCheck = true;
+
+      meta = {
+        description = "Post-modern modal text editor";
+        homepage = "https://helix-editor.com";
+        changelog = "https://github.com/helix-editor/helix/blob/${finalAttrs.version}/CHANGELOG.md";
+        license = lib.licenses.mpl20;
+        mainProgram = "hx";
+        maintainers = with lib.maintainers; [
+          aciceri
+          danth
+          yusdacra
+        ];
+      };
+    }
+  );
+
   lockedVersionsOverlay =
     final: prev:
     lib.mapAttrs (
@@ -62,56 +149,67 @@ let
         )
       );
 
-  # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin (should use `.dylib`)
-  # See here: https://github.com/helix-editor/helix/pull/14982
-  # Switch to `stdenv.hostPlatform.extensions.sharedLibrary` once the fix above reaches the next release
-
-  grammarsFarm = runCommand "helix-grammars" { } (
-    lib.concatMapAttrsStringSep "\n" (_: grammar: ''
-      install -D ${grammar}/parser $out/${grammar.language}.so
-      ${lib.getExe removeReferencesTo} -t ${grammar} $out/${grammar.language}.so
-    '') (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars)
+  lockedGrammarsCount = lib.length (lib.attrNames lockedGrammars);
+  actualGrammarsCount = lib.length (
+    lib.attrNames (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars)
   );
 
-  lockedGrammarsCount = lib.length (lib.attrNames lockedGrammars);
+  wrap =
+    grammars:
+    let
+      # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin (should use `.dylib`)
+      # See here: https://github.com/helix-editor/helix/pull/14982
+      # Switch to `stdenv.hostPlatform.extensions.sharedLibrary` once the fix above reaches the next release
+      grammarsFarm = runCommand "helix-grammars" { } (
+        lib.concatMapStringsSep "\n" (grammar: ''
+          install -D ${grammar}/parser $out/${grammar.language}.so
+          ${lib.getExe removeReferencesTo} -t ${grammar} $out/${grammar.language}.so
+        '') grammars
+      );
 
-  runtimeDir = runCommand "helix-runtime" { } ''
-    mkdir -p $out
-    ln -s ${grammarsFarm} $out/grammars
-    cp -r --no-preserve=mode ${helix-unwrapped.src}/runtime/queries $out
-    count=$(ls -1 "$out/grammars/" | wc -l)
-    if [ "$count" -ne ${toString lockedGrammarsCount} ]; then
-      echo "Expected ${toString lockedGrammarsCount} grammars, found $count"
-      exit 1
-    fi
-  '';
-in
+      runtimeDir = runCommand "helix-runtime" { } ''
+        mkdir -p $out
+        ln -s ${grammarsFarm} $out/grammars
+        cp -r --no-preserve=mode ${helix-unwrapped.src}/runtime/queries $out
+      '';
+    in
+    symlinkJoin {
+      pname = "helix";
+      inherit (helix-unwrapped) version;
 
-symlinkJoin {
-  pname = "helix";
-  inherit (helix-unwrapped) version;
+      paths = [ helix-unwrapped ];
+      nativeBuildInputs = [ makeBinaryWrapper ];
 
-  paths = [ helix-unwrapped ];
-  nativeBuildInputs = [ makeBinaryWrapper ];
+      postBuild = ''
+        wrapProgram $out/bin/hx --set HELIX_RUNTIME "${runtimeDir}"
+      '';
 
-  postBuild = ''
-    wrapProgram $out/bin/hx --set HELIX_RUNTIME "${runtimeDir}"
-  '';
+      passthru = {
+        runtime = runtimeDir;
+        inherit helix-unwrapped;
+      };
+
+      meta = {
+        inherit (helix-unwrapped.meta)
+          description
+          homepage
+          changelog
+          license
+          mainProgram
+          maintainers
+          ;
+      };
+    };
+
+  allGrammars = lib.attrValues (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars);
+in
+
+assert lockedGrammarsCount == actualGrammarsCount;
 
-  passthru = {
+(wrap allGrammars).overrideAttrs (prev: {
+  passthru = (prev.passthru or { }) // {
     updateScript = ./update.sh;
-    runtime = runtimeDir;
     inherit tree-sitter-grammars;
+    withGrammars = selector: wrap (selector tree-sitter-grammars);
   };
-
-  meta = {
-    inherit (helix-unwrapped.meta)
-      description
-      homepage
-      changelog
-      license
-      mainProgram
-      maintainers
-      ;
-  };
-}
+})
diff --git a/pkgs/by-name/he/helix/update.sh b/pkgs/by-name/he/helix/update.sh
index c143f5d1fde5..be1304f3ddf9 100755
--- a/pkgs/by-name/he/helix/update.sh
+++ b/pkgs/by-name/he/helix/update.sh
@@ -6,10 +6,10 @@ set -euo pipefail
 SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 
 echo "Updating helix source to the latest stable..."
-nix-update helix-unwrapped
+nix-update helix.helix-unwrapped
 
 echo "Fetching updated helixSource..."
-HELIX_SRC=$(nix-instantiate --eval -A "helix-unwrapped.src.outPath" --raw)
+HELIX_SRC=$(nix-build --no-out-link -A "helix.helix-unwrapped.src")
 
 echo "Generating grammars.json..."
 "$SCRIPT_DIR/generate_grammars.py" \
