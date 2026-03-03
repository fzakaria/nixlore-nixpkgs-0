From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] helix-unwrapped: init at 25.07.1
Date: Tue, 03 Mar 2026 15:50:19 +0000
Message-ID: <496253.patch.1193a3579f9d@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253/commits/1193a3579f9d4ed836865c4a3d7ffa5fff32ba78
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../helix-unwrapped/mdbook-0.5-support.patch  |  14 ++
 pkgs/by-name/he/helix-unwrapped/package.nix   |  91 ++++++++
 .../by-name/he/helix/mdbook-0.5-support.patch |  14 --
 pkgs/by-name/he/helix/package.nix             | 217 +++++++-----------
 pkgs/by-name/he/helix/update.sh               |   4 +-
 5 files changed, 188 insertions(+), 152 deletions(-)
 create mode 100644 pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch
 create mode 100644 pkgs/by-name/he/helix-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/he/helix/mdbook-0.5-support.patch

diff --git a/pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch b/pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch
new file mode 100644
index 000000000000..11591af15937
--- /dev/null
+++ b/pkgs/by-name/he/helix-unwrapped/mdbook-0.5-support.patch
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
diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
new file mode 100644
index 000000000000..5b520dc6bbfd
--- /dev/null
+++ b/pkgs/by-name/he/helix-unwrapped/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  runCommand,
+  installShellFiles,
+  mdbook,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    defaultRuntimeDir = runCommand "helix-default-runtime" { } ''
+      cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
+      rm -rf $out/grammars $out/queries
+    '';
+  in
+  {
+    pname = "helix-unwrapped";
+    version = "25.07.1";
+
+    outputs = [
+      "out"
+      "doc"
+    ];
+
+    src = fetchFromGitHub {
+      owner = "helix-editor";
+      repo = "helix";
+      tag = finalAttrs.version;
+      hash = "sha256-RFSzGAcB0mMg/02ykYfTWXzQjLFu2CJ4BkS5HZ/6pBo=";
+    };
+
+    cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
+
+    patches = [
+      # Support mdbook 0.5.x: escape HTML tags in command descriptions
+      ./mdbook-0.5-support.patch
+    ];
+
+    postPatch = ''
+      # mdbook 0.5 uses asset hashing for CSS/JS files
+      # Remove custom theme to use default mdbook theme with correct asset references
+      rm -f book/theme/index.hbs
+    '';
+
+    nativeBuildInputs = [
+      installShellFiles
+      mdbook
+    ];
+
+    env = {
+      # disable fetching and building of tree-sitter grammars in the helix-term build.rs
+      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
+      HELIX_DEFAULT_RUNTIME = defaultRuntimeDir;
+    };
+
+    postBuild = ''
+      mdbook build book -d ../book-html
+    '';
+
+    postInstall = ''
+      installShellCompletion contrib/completion/hx.{bash,fish,zsh}
+      mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
+      cp contrib/Helix.desktop $out/share/applications/Helix.desktop
+      cp contrib/helix.png $out/share/icons/hicolor/256x256/apps/helix.png
+      mkdir -p $doc/share/doc
+      cp -r ../book-html $doc/share/doc/$name
+    '';
+
+    nativeInstallCheckInputs = [
+      versionCheckHook
+    ];
+    versionCheckProgram = "${placeholder "out"}/bin/hx";
+    doInstallCheck = true;
+
+    meta = {
+      description = "Post-modern modal text editor";
+      homepage = "https://helix-editor.com";
+      changelog = "https://github.com/helix-editor/helix/blob/${finalAttrs.version}/CHANGELOG.md";
+      license = lib.licenses.mpl20;
+      mainProgram = "hx";
+      maintainers = with lib.maintainers; [
+        aciceri
+        danth
+        yusdacra
+      ];
+    };
+  }
+)
diff --git a/pkgs/by-name/he/helix/mdbook-0.5-support.patch b/pkgs/by-name/he/helix/mdbook-0.5-support.patch
deleted file mode 100644
index 11591af15937..000000000000
--- a/pkgs/by-name/he/helix/mdbook-0.5-support.patch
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
diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index b66ba8dfa721..60dc5ecf6d66 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -1,12 +1,9 @@
 {
-  fetchFromGitHub,
   lib,
-  rustPlatform,
-  mdbook,
-  gitMinimal,
-  installShellFiles,
-  versionCheckHook,
+  symlinkJoin,
   runCommand,
+  makeBinaryWrapper,
+  helix-unwrapped,
   removeReferencesTo,
   pkgs,
   tree-sitter,
@@ -22,133 +19,81 @@
     }
   ),
 }:
-
-rustPlatform.buildRustPackage (
-  finalAttrs:
-  let
-    lockedVersionsOverlay =
-      final: prev:
-      lib.mapAttrs (
-        drvName: grammar:
-        let
-          lockedGrammar = lockedGrammars.${lib.removePrefix "tree-sitter-" drvName};
-        in
-        (prev.${drvName}.override {
-          location = lockedGrammar.subpath;
-        }).overrideAttrs
-          {
-            version = lib.sources.shortRev lockedGrammar.nurl.args.rev;
-            src = (pkgs.${lockedGrammar.nurl.fetcher} lockedGrammar.nurl.args);
-          }
-      ) prev;
-
-    tree-sitter-grammars =
-      lib.filterAttrs (drvName: _: lib.hasAttr (lib.removePrefix "tree-sitter-" drvName) lockedGrammars)
-        (
-          tree-sitter.grammarsScope.overrideScope (
-            lib.composeExtensions lockedVersionsOverlay grammarsOverlay
-          )
-        );
-
-    # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin (should use `.dylib`)
-    # See here: https://github.com/helix-editor/helix/pull/14982
-    # Switch to `stdenv.hostPlatform.extensions.sharedLibrary` once the fix above reaches the next release
-
-    grammarsFarm = runCommand "helix-grammars" { } (
-      lib.concatMapAttrsStringSep "\n" (_: grammar: ''
-        install -D ${grammar}/parser $out/${grammar.language}.so
-        ${lib.getExe removeReferencesTo} -t ${grammar} $out/${grammar.language}.so
-      '') (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars)
-    );
-
-    lockedGrammarsCount = lib.length (lib.attrNames lockedGrammars);
-
-    runtimeDir = runCommand "helix-runtime" { } ''
-      cp -r --no-preserve=mode ${finalAttrs.src}/runtime $out
-      rm -r $out/grammars
-      ln -s ${grammarsFarm} $out/grammars
-      count=$(ls -1 "$out/grammars/" | wc -l)
-      if [ "$count" -ne ${toString lockedGrammarsCount} ]; then
-        echo "Expected ${toString lockedGrammarsCount} grammars, found $count"
-        exit 1
-      fi
-    '';
-  in
-  {
-    pname = "helix";
-    version = "25.07.1";
-    outputs = [
-      "out"
-      "doc"
-    ];
-
-    src = fetchFromGitHub {
-      owner = "helix-editor";
-      repo = "helix";
-      tag = "${finalAttrs.version}";
-      hash = "sha256-RFSzGAcB0mMg/02ykYfTWXzQjLFu2CJ4BkS5HZ/6pBo=";
-    };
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
-    cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
-
-    nativeBuildInputs = [
-      gitMinimal
-      installShellFiles
-      mdbook
-    ];
-
-    env = {
-      HELIX_DEFAULT_RUNTIME = runtimeDir;
-      HELIX_DISABLE_AUTO_GRAMMAR_BUILD = "1";
-    };
-
-    postBuild = ''
-      mdbook build book -d ../book-html
-    '';
-
-    postInstall = ''
-      mkdir -p $out/lib $doc/share/doc
-      installShellCompletion contrib/completion/hx.{bash,fish,zsh}
-      mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
-      cp contrib/Helix.desktop $out/share/applications/Helix.desktop
-      cp contrib/helix.png $out/share/icons/hicolor/256x256/apps/helix.png
-      cp -r ../book-html $doc/share/doc/$name
-    '';
-
-    nativeInstallCheckInputs = [
-      versionCheckHook
-    ];
-    versionCheckProgram = "${placeholder "out"}/bin/hx";
-    doInstallCheck = true;
-
-    passthru = {
-      updateScript = ./update.sh;
-      runtime = runtimeDir;
-      inherit tree-sitter-grammars;
-    };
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
+let
+  lockedVersionsOverlay =
+    final: prev:
+    lib.mapAttrs (
+      drvName: grammar:
+      let
+        lockedGrammar = lockedGrammars.${lib.removePrefix "tree-sitter-" drvName};
+      in
+      (prev.${drvName}.override {
+        location = lockedGrammar.subpath;
+      }).overrideAttrs
+        {
+          version = lib.sources.shortRev lockedGrammar.nurl.args.rev;
+          src = (pkgs.${lockedGrammar.nurl.fetcher} lockedGrammar.nurl.args);
+        }
+    ) prev;
+
+  tree-sitter-grammars =
+    lib.filterAttrs (drvName: _: lib.hasAttr (lib.removePrefix "tree-sitter-" drvName) lockedGrammars)
+      (
+        tree-sitter.grammarsScope.overrideScope (
+          lib.composeExtensions lockedVersionsOverlay grammarsOverlay
+        )
+      );
+
+  # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin (should use `.dylib`)
+  # See here: https://github.com/helix-editor/helix/pull/14982
+  # Switch to `stdenv.hostPlatform.extensions.sharedLibrary` once the fix above reaches the next release
+
+  grammarsFarm = runCommand "helix-grammars" { } (
+    lib.concatMapAttrsStringSep "\n" (_: grammar: ''
+      install -D ${grammar}/parser $out/${grammar.language}.so
+      ${lib.getExe removeReferencesTo} -t ${grammar} $out/${grammar.language}.so
+    '') (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars)
+  );
+
+  lockedGrammarsCount = lib.length (lib.attrNames lockedGrammars);
+
+  runtimeDir = runCommand "helix-runtime" { } ''
+    mkdir -p $out
+    ln -s ${grammarsFarm} $out/grammars
+    cp -r --no-preserve=mode ${helix-unwrapped.src}/runtime/queries $out
+    count=$(ls -1 "$out/grammars/" | wc -l)
+    if [ "$count" -ne ${toString lockedGrammarsCount} ]; then
+      echo "Expected ${toString lockedGrammarsCount} grammars, found $count"
+      exit 1
+    fi
+  '';
+in
+
+symlinkJoin {
+  pname = "helix";
+  inherit (helix-unwrapped) version;
+
+  paths = [ helix-unwrapped ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/hx --set HELIX_RUNTIME "${runtimeDir}"
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    runtime = runtimeDir;
+    inherit tree-sitter-grammars;
+  };
+
+  meta = {
+    inherit (helix-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      mainProgram
+      maintainers
+      ;
+  };
+}
diff --git a/pkgs/by-name/he/helix/update.sh b/pkgs/by-name/he/helix/update.sh
index 096374e02693..c143f5d1fde5 100755
--- a/pkgs/by-name/he/helix/update.sh
+++ b/pkgs/by-name/he/helix/update.sh
@@ -6,10 +6,10 @@ set -euo pipefail
 SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 
 echo "Updating helix source to the latest stable..."
-nix-update helix
+nix-update helix-unwrapped
 
 echo "Fetching updated helixSource..."
-HELIX_SRC=$(nix-instantiate --eval -A "helix.src.outPath" --raw)
+HELIX_SRC=$(nix-instantiate --eval -A "helix-unwrapped.src.outPath" --raw)
 
 echo "Generating grammars.json..."
 "$SCRIPT_DIR/generate_grammars.py" \
