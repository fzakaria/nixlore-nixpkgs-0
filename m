From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka-unwrapped: 1.12.217 -> 1.12.218; migrate to by-name
Date: Fri, 01 May 2026 16:38:33 +0000
Message-ID: <515535.patch.bf632643fd56@nixpkgs.nixlore.dev>
In-Reply-To: <515535@nixpkgs.nixlore.dev>
References: <515535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515535/commits/bf632643fd5647bcf366c68c496041fd5e9c8c37
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ba/babashka-unwrapped/completions/bb.bash |   5 +
 .../ba/babashka-unwrapped/completions/bb.fish |   9 ++
 .../ba/babashka-unwrapped/completions/bb.zsh  |   6 +
 .../by-name/ba/babashka-unwrapped/package.nix | 114 ++++++++++++++++++
 pkgs/by-name/ba/babashka/clojure-tools.nix    |  16 +++
 pkgs/by-name/ba/babashka/package.nix          |  65 ++++++++++
 .../interpreters/babashka/clojure-tools.nix   |  16 ---
 .../interpreters/babashka/completions/bb.bash |   5 -
 .../interpreters/babashka/completions/bb.fish |   9 --
 .../interpreters/babashka/completions/bb.zsh  |   6 -
 .../interpreters/babashka/default.nix         | 114 ------------------
 .../interpreters/babashka/wrapped.nix         |  65 ----------
 pkgs/top-level/all-packages.nix               |   3 -
 13 files changed, 215 insertions(+), 218 deletions(-)
 create mode 100644 pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash
 create mode 100644 pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish
 create mode 100644 pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh
 create mode 100644 pkgs/by-name/ba/babashka-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ba/babashka/clojure-tools.nix
 create mode 100644 pkgs/by-name/ba/babashka/package.nix
 delete mode 100644 pkgs/development/interpreters/babashka/clojure-tools.nix
 delete mode 100644 pkgs/development/interpreters/babashka/completions/bb.bash
 delete mode 100644 pkgs/development/interpreters/babashka/completions/bb.fish
 delete mode 100644 pkgs/development/interpreters/babashka/completions/bb.zsh
 delete mode 100644 pkgs/development/interpreters/babashka/default.nix
 delete mode 100644 pkgs/development/interpreters/babashka/wrapped.nix

diff --git a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash
new file mode 100644
index 000000000000..9746fd02a058
--- /dev/null
+++ b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash
@@ -0,0 +1,5 @@
+_bb_tasks() {
+    COMPREPLY=( $(compgen -W "$(bb tasks |tail -n +3 |cut -f1 -d ' ')" -- ${COMP_WORDS[COMP_CWORD]}) );
+}
+# autocomplete filenames as well
+complete -f -F _bb_tasks bb
diff --git a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish
new file mode 100644
index 000000000000..36cf89fbced7
--- /dev/null
+++ b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish
@@ -0,0 +1,9 @@
+function __bb_complete_tasks
+  if not test "$__bb_tasks"
+    set -g __bb_tasks (bb tasks |tail -n +3 |cut -f1 -d ' ')
+  end
+
+  printf "%s\n" $__bb_tasks
+end
+
+complete -c bb -a "(__bb_complete_tasks)" -d 'tasks'
diff --git a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh
new file mode 100644
index 000000000000..508219740529
--- /dev/null
+++ b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh
@@ -0,0 +1,6 @@
+_bb_tasks() {
+    local matches=(`bb tasks |tail -n +3 |cut -f1 -d ' '`)
+    compadd -a matches
+    _files # autocomplete filenames as well
+}
+compdef _bb_tasks bb
diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
new file mode 100644
index 000000000000..e762e658beaa
--- /dev/null
+++ b/pkgs/by-name/ba/babashka-unwrapped/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  buildGraalvmNativeImage,
+  fetchurl,
+  writeScript,
+  installShellFiles,
+}:
+
+buildGraalvmNativeImage (finalAttrs: {
+  pname = "babashka-unwrapped";
+  version = "1.12.218";
+
+  src = fetchurl {
+    url = "https://github.com/babashka/babashka/releases/download/v${finalAttrs.version}/babashka-${finalAttrs.version}-standalone.jar";
+    sha256 = "sha256-CEApb2noPYfRYRDTo1RBLOZELvEuxGO4HW1CB//bky8=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  extraNativeImageBuildArgs = [
+    "-H:+ReportExceptionStackTraces"
+    "--no-fallback"
+    "--native-image-info"
+    "--enable-preview"
+  ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/bb --version | fgrep '${finalAttrs.version}'
+    $out/bin/bb '(+ 1 2)' | fgrep '3'
+    $out/bin/bb '(vec (dedupe *input*))' <<< '[1 1 1 1 2]' | fgrep '[1 2]'
+    $out/bin/bb '(prn "bépo àê")' | fgrep 'bépo àê'
+    $out/bin/bb '(:out (babashka.process/sh "echo" "ä"))' | fgrep 'ä'
+    $out/bin/bb '(into-array [:f])'
+
+    runHook postInstallCheck
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd bb --bash ${./completions/bb.bash}
+    installShellCompletion --cmd bb --zsh ${./completions/bb.zsh}
+    installShellCompletion --cmd bb --fish ${./completions/bb.fish}
+  '';
+
+  passthru.updateScript = writeScript "update-babashka" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts jq libarchive
+
+    set -euo pipefail
+    shopt -s inherit_errexit
+
+    latest_version="$(curl \
+      ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+      -fsL "https://api.github.com/repos/babashka/babashka/releases/latest" \
+      | jq -r '.tag_name')"
+
+    if [ "$(update-source-version babashka-unwrapped "''${latest_version/v/}" --print-changes)" = "[]" ]; then
+      # no need to update babashka.clojure-tools when babashka-unwrapped wasn't updated
+      exit 0
+    fi
+
+    clojure_tools_version=$(curl \
+      -fsL \
+      "https://github.com/babashka/babashka/releases/download/''${latest_version}/babashka-''${latest_version/v/}-standalone.jar" \
+      | bsdtar -qxOf - borkdude/deps.clj \
+      | ${lib.getExe finalAttrs.finalPackage} -I -o -e "(or (some->> *input* (filter #(= '(def version) (take 2 %))) first last last last) (throw (ex-info \"Couldn't find expected '(def version ...)' form in 'borkdude/deps.clj'.\" {})))")
+
+    update-source-version babashka.clojure-tools "$clojure_tools_version" \
+      --file="pkgs/by-name/ba/babashka/clojure-tools.nix"
+  '';
+
+  meta = {
+    description = "Clojure babushka for the grey areas of Bash";
+    longDescription = ''
+      The main idea behind babashka is to leverage Clojure in places where you
+      would be using bash otherwise.
+
+      As one user described it:
+
+          I’m quite at home in Bash most of the time, but there’s a substantial
+          grey area of things that are too complicated to be simple in bash, but
+          too simple to be worth writing a clj/s script for. Babashka really
+          seems to hit the sweet spot for those cases.
+
+      Goals:
+
+      - Low latency Clojure scripting alternative to JVM Clojure.
+      - Easy installation: grab the self-contained binary and run. No JVM needed.
+      - Familiarity and portability:
+        - Scripts should be compatible with JVM Clojure as much as possible
+        - Scripts should be platform-independent as much as possible. Babashka
+          offers support for linux, macOS and Windows.
+      - Allow interop with commonly used classes like java.io.File and System
+      - Multi-threading support (pmap, future, core.async)
+      - Batteries included (tools.cli, cheshire, ...)
+      - Library support via popular tools like the clojure CLI
+    '';
+    homepage = "https://github.com/babashka/babashka";
+    changelog = "https://github.com/babashka/babashka/blob/v${finalAttrs.version}/CHANGELOG.md";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.epl10;
+    mainProgram = "bb";
+    maintainers = with lib.maintainers; [
+      bandresen
+      bhougland
+      deejayem
+      DerGuteMoritz
+      jlesquembre
+    ];
+  };
+})
diff --git a/pkgs/by-name/ba/babashka/clojure-tools.nix b/pkgs/by-name/ba/babashka/clojure-tools.nix
new file mode 100644
index 000000000000..a537a00c7389
--- /dev/null
+++ b/pkgs/by-name/ba/babashka/clojure-tools.nix
@@ -0,0 +1,16 @@
+# This file tracks the Clojure tools version required by babashka.
+# See https://github.com/borkdude/deps.clj#deps_clj_tools_version for background.
+# The `updateScript` provided in babashka-unwrapped takes care of keeping it in sync, as well.
+{
+  clojure,
+  fetchurl,
+}:
+clojure.overrideAttrs (previousAttrs: {
+  pname = "babashka-clojure-tools";
+  version = "1.12.4.1618";
+
+  src = fetchurl {
+    url = previousAttrs.src.url;
+    hash = "sha256-E3adptY6mN6yAkN4rhpk5O4hGsEDU0DfynppRMQc3iE=";
+  };
+})
diff --git a/pkgs/by-name/ba/babashka/package.nix b/pkgs/by-name/ba/babashka/package.nix
new file mode 100644
index 000000000000..cfdfc0910b6b
--- /dev/null
+++ b/pkgs/by-name/ba/babashka/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenvNoCC,
+  lib,
+  babashka-unwrapped,
+  callPackage,
+  makeWrapper,
+  installShellFiles,
+  rlwrap,
+  clojureToolsBabashka ? callPackage ./clojure-tools.nix { },
+  jdkBabashka ? clojureToolsBabashka.jdk,
+
+  # rlwrap is a small utility to allow the editing of keyboard input, see
+  # https://book.babashka.org/#_repl
+  #
+  # NOTE In some cases, rlwrap prints some extra empty lines. That behavior can
+  # break some babashka scripts. For this reason, it is disabled by default. See:
+  # https://github.com/NixOS/nixpkgs/issues/246839
+  # https://github.com/NixOS/nixpkgs/pull/248207
+  withRlwrap ? false,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "babashka";
+  inherit (babashka-unwrapped) version meta doInstallCheck;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  installPhase =
+    let
+      unwrapped-bin = "${babashka-unwrapped}/bin/bb";
+    in
+    ''
+      mkdir -p $out/clojure_tools
+      ln -s -t $out/clojure_tools ${clojureToolsBabashka}/*.edn
+      ln -s -t $out/clojure_tools ${clojureToolsBabashka}/libexec/*
+
+      makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
+        --inherit-argv0 \
+        --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
+        --set-default JAVA_HOME ${jdkBabashka}
+
+      installShellCompletion --cmd bb --bash ${babashka-unwrapped}/share/bash-completion/completions/bb.bash
+      installShellCompletion --cmd bb --zsh ${babashka-unwrapped}/share/zsh/site-functions/_bb
+      installShellCompletion --cmd bb --fish ${babashka-unwrapped}/share/fish/vendor_completions.d/bb.fish
+    ''
+    + lib.optionalString withRlwrap ''
+      substituteInPlace $out/bin/bb \
+        --replace '"${unwrapped-bin}"' '"${rlwrap}/bin/rlwrap" "${unwrapped-bin}"'
+    '';
+
+  installCheckPhase = ''
+    ${babashka-unwrapped.installCheckPhase}
+    # Needed for Darwin compat, see https://github.com/borkdude/deps.clj/issues/114
+    export CLJ_CONFIG="$TMP/.clojure"
+    $out/bin/bb clojure --version | grep -wF '${clojureToolsBabashka.version}'
+  '';
+
+  passthru.unwrapped = babashka-unwrapped;
+  passthru.clojure-tools = clojureToolsBabashka;
+})
diff --git a/pkgs/development/interpreters/babashka/clojure-tools.nix b/pkgs/development/interpreters/babashka/clojure-tools.nix
deleted file mode 100644
index a8f87bc735b6..000000000000
--- a/pkgs/development/interpreters/babashka/clojure-tools.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-# This file tracks the Clojure tools version required by babashka.
-# See https://github.com/borkdude/deps.clj#deps_clj_tools_version for background.
-# The `updateScript` provided in default.nix takes care of keeping it in sync, as well.
-{
-  clojure,
-  fetchurl,
-}:
-clojure.overrideAttrs (previousAttrs: {
-  pname = "babashka-clojure-tools";
-  version = "1.12.4.1597";
-
-  src = fetchurl {
-    url = previousAttrs.src.url;
-    hash = "sha256-DgEvXVExaexDTLoonh/fVS5nHjgekL6BlFYLM9X6wkM=";
-  };
-})
diff --git a/pkgs/development/interpreters/babashka/completions/bb.bash b/pkgs/development/interpreters/babashka/completions/bb.bash
deleted file mode 100644
index 9746fd02a058..000000000000
--- a/pkgs/development/interpreters/babashka/completions/bb.bash
+++ /dev/null
@@ -1,5 +0,0 @@
-_bb_tasks() {
-    COMPREPLY=( $(compgen -W "$(bb tasks |tail -n +3 |cut -f1 -d ' ')" -- ${COMP_WORDS[COMP_CWORD]}) );
-}
-# autocomplete filenames as well
-complete -f -F _bb_tasks bb
diff --git a/pkgs/development/interpreters/babashka/completions/bb.fish b/pkgs/development/interpreters/babashka/completions/bb.fish
deleted file mode 100644
index 36cf89fbced7..000000000000
--- a/pkgs/development/interpreters/babashka/completions/bb.fish
+++ /dev/null
@@ -1,9 +0,0 @@
-function __bb_complete_tasks
-  if not test "$__bb_tasks"
-    set -g __bb_tasks (bb tasks |tail -n +3 |cut -f1 -d ' ')
-  end
-
-  printf "%s\n" $__bb_tasks
-end
-
-complete -c bb -a "(__bb_complete_tasks)" -d 'tasks'
diff --git a/pkgs/development/interpreters/babashka/completions/bb.zsh b/pkgs/development/interpreters/babashka/completions/bb.zsh
deleted file mode 100644
index 508219740529..000000000000
--- a/pkgs/development/interpreters/babashka/completions/bb.zsh
+++ /dev/null
@@ -1,6 +0,0 @@
-_bb_tasks() {
-    local matches=(`bb tasks |tail -n +3 |cut -f1 -d ' '`)
-    compadd -a matches
-    _files # autocomplete filenames as well
-}
-compdef _bb_tasks bb
diff --git a/pkgs/development/interpreters/babashka/default.nix b/pkgs/development/interpreters/babashka/default.nix
deleted file mode 100644
index 0e517c67c139..000000000000
--- a/pkgs/development/interpreters/babashka/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  buildGraalvmNativeImage,
-  fetchurl,
-  writeScript,
-  installShellFiles,
-}:
-
-buildGraalvmNativeImage (finalAttrs: {
-  pname = "babashka-unwrapped";
-  version = "1.12.217";
-
-  src = fetchurl {
-    url = "https://github.com/babashka/babashka/releases/download/v${finalAttrs.version}/babashka-${finalAttrs.version}-standalone.jar";
-    sha256 = "sha256-5Nnzx2chre+h0SnM5spwiR9r4gjlyfc2FbgYa0spM34=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  extraNativeImageBuildArgs = [
-    "-H:+ReportExceptionStackTraces"
-    "--no-fallback"
-    "--native-image-info"
-    "--enable-preview"
-  ];
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/bb --version | fgrep '${finalAttrs.version}'
-    $out/bin/bb '(+ 1 2)' | fgrep '3'
-    $out/bin/bb '(vec (dedupe *input*))' <<< '[1 1 1 1 2]' | fgrep '[1 2]'
-    $out/bin/bb '(prn "bépo àê")' | fgrep 'bépo àê'
-    $out/bin/bb '(:out (babashka.process/sh "echo" "ä"))' | fgrep 'ä'
-    $out/bin/bb '(into-array [:f])'
-
-    runHook postInstallCheck
-  '';
-
-  postInstall = ''
-    installShellCompletion --cmd bb --bash ${./completions/bb.bash}
-    installShellCompletion --cmd bb --zsh ${./completions/bb.zsh}
-    installShellCompletion --cmd bb --fish ${./completions/bb.fish}
-  '';
-
-  passthru.updateScript = writeScript "update-babashka" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts jq libarchive
-
-    set -euo pipefail
-    shopt -s inherit_errexit
-
-    latest_version="$(curl \
-      ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-      -fsL "https://api.github.com/repos/babashka/babashka/releases/latest" \
-      | jq -r '.tag_name')"
-
-    if [ "$(update-source-version babashka-unwrapped "''${latest_version/v/}" --print-changes)" = "[]" ]; then
-      # no need to update babashka.clojure-tools when babashka-unwrapped wasn't updated
-      exit 0
-    fi
-
-    clojure_tools_version=$(curl \
-      -fsL \
-      "https://github.com/babashka/babashka/releases/download/''${latest_version}/babashka-''${latest_version/v/}-standalone.jar" \
-      | bsdtar -qxOf - borkdude/deps.clj \
-      | ${lib.getExe finalAttrs.finalPackage} -I -o -e "(or (some->> *input* (filter #(= '(def version) (take 2 %))) first last last last) (throw (ex-info \"Couldn't find expected '(def version ...)' form in 'borkdude/deps.clj'.\" {})))")
-
-    update-source-version babashka.clojure-tools "$clojure_tools_version" \
-      --file="pkgs/development/interpreters/babashka/clojure-tools.nix"
-  '';
-
-  meta = {
-    description = "Clojure babushka for the grey areas of Bash";
-    longDescription = ''
-      The main idea behind babashka is to leverage Clojure in places where you
-      would be using bash otherwise.
-
-      As one user described it:
-
-          I’m quite at home in Bash most of the time, but there’s a substantial
-          grey area of things that are too complicated to be simple in bash, but
-          too simple to be worth writing a clj/s script for. Babashka really
-          seems to hit the sweet spot for those cases.
-
-      Goals:
-
-      - Low latency Clojure scripting alternative to JVM Clojure.
-      - Easy installation: grab the self-contained binary and run. No JVM needed.
-      - Familiarity and portability:
-        - Scripts should be compatible with JVM Clojure as much as possible
-        - Scripts should be platform-independent as much as possible. Babashka
-          offers support for linux, macOS and Windows.
-      - Allow interop with commonly used classes like java.io.File and System
-      - Multi-threading support (pmap, future, core.async)
-      - Batteries included (tools.cli, cheshire, ...)
-      - Library support via popular tools like the clojure CLI
-    '';
-    homepage = "https://github.com/babashka/babashka";
-    changelog = "https://github.com/babashka/babashka/blob/v${finalAttrs.version}/CHANGELOG.md";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.epl10;
-    mainProgram = "bb";
-    maintainers = with lib.maintainers; [
-      bandresen
-      bhougland
-      deejayem
-      DerGuteMoritz
-      jlesquembre
-    ];
-  };
-})
diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
deleted file mode 100644
index cfdfc0910b6b..000000000000
--- a/pkgs/development/interpreters/babashka/wrapped.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  babashka-unwrapped,
-  callPackage,
-  makeWrapper,
-  installShellFiles,
-  rlwrap,
-  clojureToolsBabashka ? callPackage ./clojure-tools.nix { },
-  jdkBabashka ? clojureToolsBabashka.jdk,
-
-  # rlwrap is a small utility to allow the editing of keyboard input, see
-  # https://book.babashka.org/#_repl
-  #
-  # NOTE In some cases, rlwrap prints some extra empty lines. That behavior can
-  # break some babashka scripts. For this reason, it is disabled by default. See:
-  # https://github.com/NixOS/nixpkgs/issues/246839
-  # https://github.com/NixOS/nixpkgs/pull/248207
-  withRlwrap ? false,
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "babashka";
-  inherit (babashka-unwrapped) version meta doInstallCheck;
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  installPhase =
-    let
-      unwrapped-bin = "${babashka-unwrapped}/bin/bb";
-    in
-    ''
-      mkdir -p $out/clojure_tools
-      ln -s -t $out/clojure_tools ${clojureToolsBabashka}/*.edn
-      ln -s -t $out/clojure_tools ${clojureToolsBabashka}/libexec/*
-
-      makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
-        --inherit-argv0 \
-        --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
-        --set-default JAVA_HOME ${jdkBabashka}
-
-      installShellCompletion --cmd bb --bash ${babashka-unwrapped}/share/bash-completion/completions/bb.bash
-      installShellCompletion --cmd bb --zsh ${babashka-unwrapped}/share/zsh/site-functions/_bb
-      installShellCompletion --cmd bb --fish ${babashka-unwrapped}/share/fish/vendor_completions.d/bb.fish
-    ''
-    + lib.optionalString withRlwrap ''
-      substituteInPlace $out/bin/bb \
-        --replace '"${unwrapped-bin}"' '"${rlwrap}/bin/rlwrap" "${unwrapped-bin}"'
-    '';
-
-  installCheckPhase = ''
-    ${babashka-unwrapped.installCheckPhase}
-    # Needed for Darwin compat, see https://github.com/borkdude/deps.clj/issues/114
-    export CLJ_CONFIG="$TMP/.clojure"
-    $out/bin/bb clojure --version | grep -wF '${clojureToolsBabashka.version}'
-  '';
-
-  passthru.unwrapped = babashka-unwrapped;
-  passthru.clojure-tools = clojureToolsBabashka;
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee06ca3ffbb6..312ceec88991 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4719,9 +4719,6 @@ with pkgs;
   acl2 = callPackage ../development/interpreters/acl2 { };
   acl2-minimal = callPackage ../development/interpreters/acl2 { certifyBooks = false; };
 
-  babashka-unwrapped = callPackage ../development/interpreters/babashka { };
-  babashka = callPackage ../development/interpreters/babashka/wrapped.nix { };
-
   uiua-unstable = callPackage ../by-name/ui/uiua/package.nix { uiua_versionType = "unstable"; };
 
   # BQN interpreters and compilers
