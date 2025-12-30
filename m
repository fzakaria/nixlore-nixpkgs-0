From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: migrate to by-name
Date: Tue, 30 Dec 2025 19:03:24 +0000
Message-ID: <475378.patch.18d56f8c1576@nixpkgs.nixlore.dev>
In-Reply-To: <475378@nixpkgs.nixlore.dev>
References: <475378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475378/commits/18d56f8c1576f831e8c51c267b10caed35ca29c9
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure/package.nix           | 124 ++++++++++++++++++
 .../interpreters/clojure/default.nix          | 122 -----------------
 pkgs/top-level/all-packages.nix               |   7 -
 3 files changed, 124 insertions(+), 129 deletions(-)
 create mode 100644 pkgs/by-name/cl/clojure/package.nix
 delete mode 100644 pkgs/development/interpreters/clojure/default.nix

diff --git a/pkgs/by-name/cl/clojure/package.nix b/pkgs/by-name/cl/clojure/package.nix
new file mode 100644
index 000000000000..0e4ef2efe6f8
--- /dev/null
+++ b/pkgs/by-name/cl/clojure/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  bashNonInteractive,
+  fetchurl,
+  installShellFiles,
+  # Be careful if you remove this, out-of-tree consumers expect to
+  # be able to override `jdk`.
+  jdk,
+  rlwrap,
+  makeWrapper,
+  writeScript,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clojure";
+  version = "1.12.3.1577";
+
+  src = fetchurl {
+    # https://github.com/clojure/brew-install/releases
+    url = "https://github.com/clojure/brew-install/releases/download/${finalAttrs.version}/clojure-tools-${finalAttrs.version}.tar.gz";
+    hash = "sha256-u/hROuiLmHPpeBroaty1YLgSCcZv6Uy+ckKK85seusw=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  strictDeps = true;
+
+  # See https://github.com/clojure/brew-install/blob/1.10.3/src/main/resources/clojure/install/linux-install.sh
+  installPhase =
+    let
+      binPath = lib.makeBinPath [
+        rlwrap
+        jdk
+      ];
+    in
+    ''
+      runHook preInstall
+
+      clojure_lib_dir=$out
+      bin_dir=$out/bin
+
+      echo "Installing libs into $clojure_lib_dir"
+      install -Dm644 deps.edn "$clojure_lib_dir/deps.edn"
+      install -Dm644 example-deps.edn "$clojure_lib_dir/example-deps.edn"
+      install -Dm644 tools.edn "$clojure_lib_dir/tools.edn"
+      install -Dm644 exec.jar "$clojure_lib_dir/libexec/exec.jar"
+      install -Dm644 clojure-tools-${finalAttrs.version}.jar "$clojure_lib_dir/libexec/clojure-tools-${finalAttrs.version}.jar"
+
+      echo "Installing clojure and clj into $bin_dir"
+      substituteInPlace clojure --replace PREFIX $out
+      substituteInPlace clj --replace BINDIR $bin_dir
+      install -Dm755 clojure "$bin_dir/clojure"
+      install -Dm755 clj "$bin_dir/clj"
+
+      wrapProgram $bin_dir/clojure --prefix PATH : $out/bin:${binPath}
+      wrapProgram $bin_dir/clj --prefix PATH : $out/bin:${binPath}
+
+      installManPage clj.1 clojure.1
+
+      runHook postInstall
+    '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    CLJ_CONFIG=$TMPDIR CLJ_CACHE=$TMPDIR/.clj_cache $out/bin/clojure \
+      -Spath \
+      -Sverbose \
+      -Scp $out/libexec/clojure-tools-${finalAttrs.version}.jar
+  '';
+
+  passthru.updateScript = writeScript "update-clojure" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts jq
+
+    set -euo pipefail
+    shopt -s inherit_errexit
+
+    # `jq -r '.[0].name'` results in `v0.0`
+    latest_version="$(curl \
+      ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+      -fsL "https://api.github.com/repos/clojure/brew-install/tags" \
+      | jq -r '.[1].name')"
+
+    update-source-version clojure "$latest_version"
+  '';
+
+  passthru.jdk = jdk;
+
+  meta = {
+    description = "Lisp dialect for the JVM";
+    homepage = "https://clojure.org/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.epl10;
+    longDescription = ''
+      Clojure is a dynamic programming language that targets the Java
+      Virtual Machine. It is designed to be a general-purpose language,
+      combining the approachability and interactive development of a
+      scripting language with an efficient and robust infrastructure for
+      multithreaded programming. Clojure is a compiled language - it
+      compiles directly to JVM bytecode, yet remains completely
+      dynamic. Every feature supported by Clojure is supported at
+      runtime. Clojure provides easy access to the Java frameworks, with
+      optional type hints and type inference, to ensure that calls to Java
+      can avoid reflection.
+
+      Clojure is a dialect of Lisp, and shares with Lisp the code-as-data
+      philosophy and a powerful macro system. Clojure is predominantly a
+      functional programming language, and features a rich set of immutable,
+      persistent data structures. When mutable state is needed, Clojure
+      offers a software transactional memory system and reactive Agent
+      system that ensure clean, correct, multithreaded designs.
+    '';
+    maintainers = with lib.maintainers; [ jlesquembre ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
deleted file mode 100644
index eadf0f60b41a..000000000000
--- a/pkgs/development/interpreters/clojure/default.nix
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  lib,
-  stdenv,
-  bashNonInteractive,
-  fetchurl,
-  installShellFiles,
-  jdk,
-  rlwrap,
-  makeWrapper,
-  writeScript,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clojure";
-  version = "1.12.3.1577";
-
-  src = fetchurl {
-    # https://github.com/clojure/brew-install/releases
-    url = "https://github.com/clojure/brew-install/releases/download/${finalAttrs.version}/clojure-tools-${finalAttrs.version}.tar.gz";
-    hash = "sha256-u/hROuiLmHPpeBroaty1YLgSCcZv6Uy+ckKK85seusw=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  buildInputs = [
-    bashNonInteractive
-  ];
-
-  strictDeps = true;
-
-  # See https://github.com/clojure/brew-install/blob/1.10.3/src/main/resources/clojure/install/linux-install.sh
-  installPhase =
-    let
-      binPath = lib.makeBinPath [
-        rlwrap
-        jdk
-      ];
-    in
-    ''
-      runHook preInstall
-
-      clojure_lib_dir=$out
-      bin_dir=$out/bin
-
-      echo "Installing libs into $clojure_lib_dir"
-      install -Dm644 deps.edn "$clojure_lib_dir/deps.edn"
-      install -Dm644 example-deps.edn "$clojure_lib_dir/example-deps.edn"
-      install -Dm644 tools.edn "$clojure_lib_dir/tools.edn"
-      install -Dm644 exec.jar "$clojure_lib_dir/libexec/exec.jar"
-      install -Dm644 clojure-tools-${finalAttrs.version}.jar "$clojure_lib_dir/libexec/clojure-tools-${finalAttrs.version}.jar"
-
-      echo "Installing clojure and clj into $bin_dir"
-      substituteInPlace clojure --replace PREFIX $out
-      substituteInPlace clj --replace BINDIR $bin_dir
-      install -Dm755 clojure "$bin_dir/clojure"
-      install -Dm755 clj "$bin_dir/clj"
-
-      wrapProgram $bin_dir/clojure --prefix PATH : $out/bin:${binPath}
-      wrapProgram $bin_dir/clj --prefix PATH : $out/bin:${binPath}
-
-      installManPage clj.1 clojure.1
-
-      runHook postInstall
-    '';
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    CLJ_CONFIG=$TMPDIR CLJ_CACHE=$TMPDIR/.clj_cache $out/bin/clojure \
-      -Spath \
-      -Sverbose \
-      -Scp $out/libexec/clojure-tools-${finalAttrs.version}.jar
-  '';
-
-  passthru.updateScript = writeScript "update-clojure" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl common-updater-scripts jq
-
-    set -euo pipefail
-    shopt -s inherit_errexit
-
-    # `jq -r '.[0].name'` results in `v0.0`
-    latest_version="$(curl \
-      ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-      -fsL "https://api.github.com/repos/clojure/brew-install/tags" \
-      | jq -r '.[1].name')"
-
-    update-source-version clojure "$latest_version"
-  '';
-
-  passthru.jdk = jdk;
-
-  meta = {
-    description = "Lisp dialect for the JVM";
-    homepage = "https://clojure.org/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.epl10;
-    longDescription = ''
-      Clojure is a dynamic programming language that targets the Java
-      Virtual Machine. It is designed to be a general-purpose language,
-      combining the approachability and interactive development of a
-      scripting language with an efficient and robust infrastructure for
-      multithreaded programming. Clojure is a compiled language - it
-      compiles directly to JVM bytecode, yet remains completely
-      dynamic. Every feature supported by Clojure is supported at
-      runtime. Clojure provides easy access to the Java frameworks, with
-      optional type hints and type inference, to ensure that calls to Java
-      can avoid reflection.
-
-      Clojure is a dialect of Lisp, and shares with Lisp the code-as-data
-      philosophy and a powerful macro system. Clojure is predominantly a
-      functional programming language, and features a rich set of immutable,
-      persistent data structures. When mutable state is needed, Clojure
-      offers a software transactional memory system and reactive Agent
-      system that ensure clean, correct, multithreaded designs.
-    '';
-    maintainers = with lib.maintainers; [ jlesquembre ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25b3fab9f79d..a1e5c624088c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5353,13 +5353,6 @@ with pkgs;
     xeus-cling
     ;
 
-  clojure = callPackage ../development/interpreters/clojure {
-    # set this to an LTS version of java
-    # Be careful if you remove this, out-of-tree consumers expect to
-    # be able to override `jdk`.
-    jdk = jdk21;
-  };
-
   dhall = haskell.lib.compose.justStaticExecutables haskellPackages.dhall;
 
   dhall-bash = haskell.lib.compose.justStaticExecutables haskellPackages.dhall-bash;
