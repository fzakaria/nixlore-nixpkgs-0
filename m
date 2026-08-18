From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka-unwrapped: install babashka.cli shell completions on supported versions
Date: Tue, 18 Aug 2026 12:41:44 +0000
Message-ID: <553908.patch.a42977ace82a@nixpkgs.nixlore.dev>
In-Reply-To: <553908@nixpkgs.nixlore.dev>
References: <553908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553908/commits/a42977ace82afb3d3f327f83d9a521a475f870f0
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ba/babashka-unwrapped/completions/bb.bash    |  5 -----
 .../ba/babashka-unwrapped/completions/bb.fish    |  9 ---------
 .../ba/babashka-unwrapped/completions/bb.zsh     |  6 ------
 pkgs/by-name/ba/babashka-unwrapped/package.nix   | 16 ++++++++++------
 4 files changed, 10 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash
 delete mode 100644 pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish
 delete mode 100644 pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh

diff --git a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash
deleted file mode 100644
index 9746fd02a058..000000000000
--- a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.bash
+++ /dev/null
@@ -1,5 +0,0 @@
-_bb_tasks() {
-    COMPREPLY=( $(compgen -W "$(bb tasks |tail -n +3 |cut -f1 -d ' ')" -- ${COMP_WORDS[COMP_CWORD]}) );
-}
-# autocomplete filenames as well
-complete -f -F _bb_tasks bb
diff --git a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish
deleted file mode 100644
index 36cf89fbced7..000000000000
--- a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.fish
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
diff --git a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh b/pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh
deleted file mode 100644
index 508219740529..000000000000
--- a/pkgs/by-name/ba/babashka-unwrapped/completions/bb.zsh
+++ /dev/null
@@ -1,6 +0,0 @@
-_bb_tasks() {
-    local matches=(`bb tasks |tail -n +3 |cut -f1 -d ' '`)
-    compadd -a matches
-    _files # autocomplete filenames as well
-}
-compdef _bb_tasks bb
diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
index 2e5045d65184..5e5f74507853 100644
--- a/pkgs/by-name/ba/babashka-unwrapped/package.nix
+++ b/pkgs/by-name/ba/babashka-unwrapped/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
+  stdenv,
   buildGraalvmNativeImage,
   fetchurl,
   writeScript,
   installShellFiles,
 }:
-
 buildGraalvmNativeImage (finalAttrs: {
   pname = "babashka-unwrapped";
   version = "1.13.219";
@@ -39,11 +39,15 @@ buildGraalvmNativeImage (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  postInstall = ''
-    installShellCompletion --cmd bb --bash ${./completions/bb.bash}
-    installShellCompletion --cmd bb --zsh ${./completions/bb.zsh}
-    installShellCompletion --cmd bb --fish ${./completions/bb.fish}
-  '';
+  postInstall =
+    # babashka.cli 0.12.85+ (bundled since bb 1.13.219) generates shell
+    # completions itself, see https://github.com/babashka/cli#completions
+    lib.optionalString (stdenv.hostPlatform.canExecute stdenv.buildPlatform) ''
+      installShellCompletion --cmd bb \
+        --bash <($out/bin/bb org.babashka.cli/completions snippet --shell bash --prog bb) \
+        --fish <($out/bin/bb org.babashka.cli/completions snippet --shell fish --prog bb) \
+        --zsh <($out/bin/bb org.babashka.cli/completions snippet --shell zsh --prog bb)
+    '';
 
   passthru.updateScript = writeScript "update-babashka" ''
     #!/usr/bin/env nix-shell
