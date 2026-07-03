From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: remove rlwrap
Date: Fri, 03 Jul 2026 15:29:42 +0000
Message-ID: <538144.patch.3319ea786d52@nixpkgs.nixlore.dev>
In-Reply-To: <538144@nixpkgs.nixlore.dev>
References: <538144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538144/commits/3319ea786d5217221be7c0da0f9730e13ed075ef
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Babashka now includes JLine, rlwrap is no longer needed.
---
 pkgs/by-name/ba/babashka/package.nix | 43 ++++++++--------------------
 1 file changed, 12 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ba/babashka/package.nix b/pkgs/by-name/ba/babashka/package.nix
index cfdfc0910b6b..64e5a1694f03 100644
--- a/pkgs/by-name/ba/babashka/package.nix
+++ b/pkgs/by-name/ba/babashka/package.nix
@@ -1,22 +1,11 @@
 {
   stdenvNoCC,
-  lib,
   babashka-unwrapped,
   callPackage,
   makeWrapper,
   installShellFiles,
-  rlwrap,
   clojureToolsBabashka ? callPackage ./clojure-tools.nix { },
   jdkBabashka ? clojureToolsBabashka.jdk,
-
-  # rlwrap is a small utility to allow the editing of keyboard input, see
-  # https://book.babashka.org/#_repl
-  #
-  # NOTE In some cases, rlwrap prints some extra empty lines. That behavior can
-  # break some babashka scripts. For this reason, it is disabled by default. See:
-  # https://github.com/NixOS/nixpkgs/issues/246839
-  # https://github.com/NixOS/nixpkgs/pull/248207
-  withRlwrap ? false,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "babashka";
@@ -30,28 +19,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     installShellFiles
   ];
 
-  installPhase =
-    let
-      unwrapped-bin = "${babashka-unwrapped}/bin/bb";
-    in
-    ''
-      mkdir -p $out/clojure_tools
-      ln -s -t $out/clojure_tools ${clojureToolsBabashka}/*.edn
-      ln -s -t $out/clojure_tools ${clojureToolsBabashka}/libexec/*
+  installPhase = ''
+    mkdir -p $out/clojure_tools
+    ln -s -t $out/clojure_tools ${clojureToolsBabashka}/*.edn
+    ln -s -t $out/clojure_tools ${clojureToolsBabashka}/libexec/*
 
-      makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
-        --inherit-argv0 \
-        --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
-        --set-default JAVA_HOME ${jdkBabashka}
+    makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
+      --inherit-argv0 \
+      --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
+      --set-default JAVA_HOME ${jdkBabashka}
 
-      installShellCompletion --cmd bb --bash ${babashka-unwrapped}/share/bash-completion/completions/bb.bash
-      installShellCompletion --cmd bb --zsh ${babashka-unwrapped}/share/zsh/site-functions/_bb
-      installShellCompletion --cmd bb --fish ${babashka-unwrapped}/share/fish/vendor_completions.d/bb.fish
-    ''
-    + lib.optionalString withRlwrap ''
-      substituteInPlace $out/bin/bb \
-        --replace '"${unwrapped-bin}"' '"${rlwrap}/bin/rlwrap" "${unwrapped-bin}"'
-    '';
+    installShellCompletion --cmd bb --bash ${babashka-unwrapped}/share/bash-completion/completions/bb.bash
+    installShellCompletion --cmd bb --zsh ${babashka-unwrapped}/share/zsh/site-functions/_bb
+    installShellCompletion --cmd bb --fish ${babashka-unwrapped}/share/fish/vendor_completions.d/bb.fish
+  '';
 
   installCheckPhase = ''
     ${babashka-unwrapped.installCheckPhase}
