From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-git-sh: add unwrapped variant
Date: Mon, 24 Aug 2026 19:51:42 +0000
Message-ID: <556180.patch.b591ed3b7011@nixpkgs.nixlore.dev>
In-Reply-To: <556180@nixpkgs.nixlore.dev>
References: <556180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556180/commits/b591ed3b701150b3d286e6fead68927fdc26f295
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
---
 .../fz/fzf-git-sh-unwrapped/package.nix       | 103 ++++++++++++++++++
 pkgs/by-name/fz/fzf-git-sh/package.nix        |  62 +++++------
 2 files changed, 129 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/fz/fzf-git-sh-unwrapped/package.nix

diff --git a/pkgs/by-name/fz/fzf-git-sh-unwrapped/package.nix b/pkgs/by-name/fz/fzf-git-sh-unwrapped/package.nix
new file mode 100644
index 000000000000..0263fd2362d9
--- /dev/null
+++ b/pkgs/by-name/fz/fzf-git-sh-unwrapped/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  bash,
+  fetchFromGitHub,
+  fish,
+  unstableGitUpdater,
+  writeShellScriptBin,
+  zsh,
+}:
+
+let
+  batProbe = writeShellScriptBin "bat" ''
+    echo bat-from-path
+  '';
+  fzfProbe = writeShellScriptBin "fzf" ''
+    echo fzf-from-path
+  '';
+  bashProbe = writeShellScriptBin "bash" ''
+    if [ "$1" != "$EXPECTED_FZF_GIT_SH" ]; then
+      echo "unexpected fzf-git.sh path: $1" >&2
+      exit 1
+    fi
+    exec ${bash}/bin/bash "$@"
+  '';
+in
+stdenv.mkDerivation {
+  pname = "fzf-git-sh-unwrapped";
+  version = "0-unstable-2026-08-06";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "junegunn";
+    repo = "fzf-git.sh";
+    rev = "d5b0a5dcd1e073b8bfca45338d5dfad3e5642471";
+    hash = "sha256-j7co9UjWdSMC7Ojyhuz2bIALrucF94o+irF4pJ6hgG4=";
+  };
+
+  dontBuild = true;
+  doInstallCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D fzf-git.sh $out/share/fzf-git-sh/fzf-git.sh
+    install -D fzf-git.fish $out/share/fzf-git-sh/fzf-git.fish
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    bash
+    batProbe
+    fish
+    fzfProbe
+    zsh
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cmp fzf-git.sh $out/share/fzf-git-sh/fzf-git.sh
+    cmp fzf-git.fish $out/share/fzf-git-sh/fzf-git.fish
+
+    export HOME=$(mktemp -d)
+
+    ${bash}/bin/bash --noprofile --norc -c '
+      source "$out/share/fzf-git-sh/fzf-git.sh" --run list_bindings >/dev/null
+      test "$__fzf_git" = "$out/share/fzf-git-sh/fzf-git.sh"
+      test "$(eval "$(__fzf_git_cat)" </dev/null)" = bat-from-path
+      test "$(_fzf_git_fzf)" = fzf-from-path
+      ${bash}/bin/bash "$__fzf_git" --run list_bindings | grep -Fq "CTRL-G CTRL-F for Files"
+    '
+
+    ${zsh}/bin/zsh -fc '
+      source "$out/share/fzf-git-sh/fzf-git.sh" --run list_bindings >/dev/null
+      test "$__fzf_git" = "$out/share/fzf-git-sh/fzf-git.sh"
+      test "$(_fzf_git_fzf)" = fzf-from-path
+      ${bash}/bin/bash "$__fzf_git" --run list_bindings | grep -Fq "CTRL-G CTRL-F for Files"
+    '
+
+    EXPECTED_FZF_GIT_SH="$out/share/fzf-git-sh/fzf-git.sh" \
+      PATH=${bashProbe}/bin:$PATH \
+      ${fish}/bin/fish --no-config -c '
+        source "$out/share/fzf-git-sh/fzf-git.fish"
+        __fzf_git_sh list_bindings | string match --quiet "*CTRL-G CTRL-F for Files*"
+      '
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/junegunn/fzf-git.sh";
+    description = "Bash, zsh and fish key bindings for Git objects, powered by fzf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ deejayem ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index b67cd612ef3c..821f29107e07 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -1,12 +1,11 @@
 {
-  stdenv,
-  lib,
   bash,
   bat,
   coreutils,
-  fetchFromGitHub,
   findutils,
+  fish,
   fzf,
+  fzf-git-sh-unwrapped,
   gawk,
   git,
   gnugrep,
@@ -14,23 +13,10 @@
   util-linux,
   xdg-utils,
   zsh,
-  fish,
-  unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+fzf-git-sh-unwrapped.overrideAttrs (previousAttrs: {
   pname = "fzf-git-sh";
-  version = "0-unstable-2026-08-06";
-
-  src = fetchFromGitHub {
-    owner = "junegunn";
-    repo = "fzf-git.sh";
-    rev = "d5b0a5dcd1e073b8bfca45338d5dfad3e5642471";
-    hash = "sha256-j7co9UjWdSMC7Ojyhuz2bIALrucF94o+irF4pJ6hgG4=";
-  };
-
-  dontBuild = true;
-  doInstallCheck = true;
 
   postPatch = ''
     sed -i \
@@ -49,35 +35,39 @@ stdenv.mkDerivation rec {
       -e "s,\bxdg-open\b,${xdg-utils}/bin/xdg-open," \
       -e "s,\bzsh\b,${zsh}/bin/zsh," \
       -e "/display-message\|fzf-git-\$o-widget\|\burl=\|\$remote_url =~ /!s,\bgit\b,${git}/bin/git,g" \
-      -e "s,__fzf_git=.*BASH_SOURCE.*,__fzf_git=$out/share/${pname}/fzf-git.sh," \
+      -e "s,__fzf_git=.*BASH_SOURCE.*,__fzf_git=$out/share/fzf-git-sh/fzf-git.sh," \
       -e "/__fzf_git=.*readlink.*/d" \
       fzf-git.sh
 
     sed -i \
       -e "s,\bbash\b,${bash}/bin/bash," \
-      -e "s,\''$fzf_git_sh_path\b,$out/share/${pname}," \
+      -e "s,\''$fzf_git_sh_path\b,$out/share/fzf-git-sh," \
       fzf-git.fish
   '';
 
-  installPhase = ''
-    install -D fzf-git.sh $out/share/${pname}/fzf-git.sh
-    install -D fzf-git.fish $out/share/${pname}/fzf-git.fish
-  '';
-
-  # Smoke test
   installCheckPhase = ''
     export HOME=$(mktemp -d)
-    ${bash}/bin/bash -c "source $out/share/${pname}/fzf-git.sh"
-    ${fish}/bin/fish -c "source $out/share/${pname}/fzf-git.fish"
-  '';
 
-  passthru.updateScript = unstableGitUpdater { };
+    ${bash}/bin/bash --noprofile --norc -c '
+      source "$out/share/fzf-git-sh/fzf-git.sh" --run list_bindings >/dev/null
+      test "$__fzf_git" = "$out/share/fzf-git-sh/fzf-git.sh"
+      ${bash}/bin/bash "$__fzf_git" --run list_bindings | ${gnugrep}/bin/grep -Fq "CTRL-G CTRL-F for Files"
+    '
+
+    ${zsh}/bin/zsh -fc '
+      source "$out/share/fzf-git-sh/fzf-git.sh" --run list_bindings >/dev/null
+      test "$__fzf_git" = "$out/share/fzf-git-sh/fzf-git.sh"
+      ${bash}/bin/bash "$__fzf_git" --run list_bindings | ${gnugrep}/bin/grep -Fq "CTRL-G CTRL-F for Files"
+    '
+
+    ${fish}/bin/fish --no-config -c "source $out/share/fzf-git-sh/fzf-git.fish"
+
+    ${gnugrep}/bin/grep -Fq '${fzf}/bin/fzf' $out/share/fzf-git-sh/fzf-git.sh
+    ${gnugrep}/bin/grep -Fq '${bat}/bin/bat' $out/share/fzf-git-sh/fzf-git.sh
+    ${gnugrep}/bin/grep -Fq "__fzf_git=$out/share/fzf-git-sh/fzf-git.sh" $out/share/fzf-git-sh/fzf-git.sh
+  '';
 
-  meta = {
-    homepage = "https://github.com/junegunn/fzf-git.sh";
-    description = "Bash, zsh and fish key bindings for Git objects, powered by fzf";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ deejayem ];
-    platforms = lib.platforms.all;
+  passthru = previousAttrs.passthru // {
+    unwrapped = fzf-git-sh-unwrapped;
   };
-}
+})
