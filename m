From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: Don't set DEPS_CLJ_TOOLS_DIR in wrapper
Date: Wed, 06 Aug 2025 20:18:32 +0000
Message-ID: <431575.patch.c8c3394d5653@nixpkgs.nixlore.dev>
In-Reply-To: <431575@nixpkgs.nixlore.dev>
References: <431575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431575/commits/c8c3394d56533f9faa48d773c29e9635020fc3d0
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead, introduce custom NIX_DEPS_CLJ_TOOLS_DIR so as not to also affect sub-processes spawned by
babashka (see patch comment for more details).

Resolves #431312
---
 .../default-tools-dir.patch                   | 19 +++++++++++++++++
 .../by-name/ba/babashka-unwrapped/package.nix | 21 ++++++++++++++++++-
 pkgs/by-name/ba/babashka/package.nix          |  2 +-
 3 files changed, 40 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ba/babashka-unwrapped/default-tools-dir.patch

diff --git a/pkgs/by-name/ba/babashka-unwrapped/default-tools-dir.patch b/pkgs/by-name/ba/babashka-unwrapped/default-tools-dir.patch
new file mode 100644
index 000000000000..ea2add6f675d
--- /dev/null
+++ b/pkgs/by-name/ba/babashka-unwrapped/default-tools-dir.patch
@@ -0,0 +1,19 @@
+diff --git a/borkdude/deps.clj b/borkdude/deps.clj
+index 281ead5..ab8dd7a 100755
+--- a/borkdude/deps.clj
++++ b/borkdude/deps.clj
+@@ -773,6 +773,14 @@ public class ClojureToolsDownloader {
+   Otherwise, use `DEPS_CLJ_TOOLS_DIR`"
+   []
+   (or
++   ;; The default (wrapped) babashka derivation sets `NIX_DEPS_CLJ_TOOLS_DIR` to a nix-store path.
++   ;; We use this custom variable here instead of the upstream `DEPS_CLJ_TOOLS_DIR` so that we don't
++   ;; affect subprocesses spawned by babashka which may themselves use `deps.clj`. Furthermore, we
++   ;; don't use the custom variable when `DEPS_CLJ_TOOLS_VERSION` is set because `deps.clj` would
++   ;; then try to store the desired tools version in the nix-store path which would of course fail
++   ;; because it's read-only (see https://github.com/NixOS/nixpkgs/issues/431312).
++   (when-not (*getenv-fn* "DEPS_CLJ_TOOLS_VERSION")
++     (*getenv-fn* "NIX_DEPS_CLJ_TOOLS_DIR"))
+     ;; legacy name
+    (*getenv-fn* "CLOJURE_TOOLS_DIR")
+    (*getenv-fn* "DEPS_CLJ_TOOLS_DIR")
diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
index cf4e9c77f06f..f7f2d70642af 100644
--- a/pkgs/by-name/ba/babashka-unwrapped/package.nix
+++ b/pkgs/by-name/ba/babashka-unwrapped/package.nix
@@ -4,6 +4,8 @@
   fetchurl,
   writeScript,
   installShellFiles,
+  unzip,
+  zip,
 }:
 
 buildGraalvmNativeImage (finalAttrs: {
@@ -15,7 +17,24 @@ buildGraalvmNativeImage (finalAttrs: {
     sha256 = "sha256-cVcfEt7OVKHG3I9ZSEk6mU5ULKAXJYsEEBD2D4SUZxc=";
   };
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    unzip
+    zip
+  ];
+
+  dontUnpack = false;
+  unpackCmd = "unzip -d babashka $curSrc";
+
+  patches = [
+    ./default-tools-dir.patch
+  ];
+
+  preBuild = ''
+    zip -r ../babashka.jar .
+    cd ..
+    src=babashka.jar
+  '';
 
   extraNativeImageBuildArgs = [
     "-H:+ReportExceptionStackTraces"
diff --git a/pkgs/by-name/ba/babashka/package.nix b/pkgs/by-name/ba/babashka/package.nix
index 64e5a1694f03..4954e9d20e70 100644
--- a/pkgs/by-name/ba/babashka/package.nix
+++ b/pkgs/by-name/ba/babashka/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
       --inherit-argv0 \
-      --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
+      --set NIX_DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
       --set-default JAVA_HOME ${jdkBabashka}
 
     installShellCompletion --cmd bb --bash ${babashka-unwrapped}/share/bash-completion/completions/bb.bash
