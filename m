From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-git-sh: 0-unstable-2026-08-06 -> 0-unstable-2026-10-17
Date: Tue, 06 Oct 2026 11:40:28 +0000
Message-ID: <570847.patch.f8c7973f202a@nixpkgs.nixlore.dev>
In-Reply-To: <570847@nixpkgs.nixlore.dev>
References: <570847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570847/commits/f8c7973f202a0a60679408bf14489dfea1aacf66
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-git-sh/package.nix | 63 +++++++++++++++-----------
 1 file changed, 36 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index b67cd612ef3c..58d4b51b93b3 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -18,15 +18,15 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fzf-git-sh";
-  version = "0-unstable-2026-08-06";
+  version = "0-unstable-2026-10-17";
 
   src = fetchFromGitHub {
     owner = "junegunn";
     repo = "fzf-git.sh";
-    rev = "d5b0a5dcd1e073b8bfca45338d5dfad3e5642471";
-    hash = "sha256-j7co9UjWdSMC7Ojyhuz2bIALrucF94o+irF4pJ6hgG4=";
+    rev = "57ef995e245923ae05721e876c42100a1896ad6c";
+    hash = "sha256-zSygZbc4LKb2rlKdyDUfdn/nNuqYhhbd8Ism1jfClrw=";
   };
 
   dontBuild = true;
@@ -34,48 +34,57 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     sed -i \
-      -e "s,\bfzf\b,${fzf}/bin/fzf," \
-      -e "s,\bawk\b,${gawk}/bin/awk," \
-      -e "s,\bbash\b,${bash}/bin/bash," \
-      -e "s,\bbat\b,${bat}/bin/bat," \
-      -e "s,\bcat\b,${coreutils}/bin/cat," \
-      -e "s,\bcut\b,${coreutils}/bin/cut," \
-      -e "s,\bhead\b,${coreutils}/bin/head," \
-      -e "s,\buniq\b,${coreutils}/bin/uniq," \
-      -e "s,\bcolumn\b,${util-linux}/bin/column," \
-      -e "s,\bgrep\b,${gnugrep}/bin/grep," \
-      -e "s,\bsed\b,${gnused}/bin/sed," \
-      -e "s,\bxargs\b,${findutils}/bin/xargs," \
-      -e "s,\bxdg-open\b,${xdg-utils}/bin/xdg-open," \
-      -e "s,\bzsh\b,${zsh}/bin/zsh," \
-      -e "/display-message\|fzf-git-\$o-widget\|\burl=\|\$remote_url =~ /!s,\bgit\b,${git}/bin/git,g" \
-      -e "s,__fzf_git=.*BASH_SOURCE.*,__fzf_git=$out/share/${pname}/fzf-git.sh," \
+      -e "/fzf-git-\$o-widget/!s,\bfzf\b,${lib.getExe fzf},g" \
+      -e "s,\bawk\b,${lib.getExe' gawk "awk"},g" \
+      -e "s,\bbash\b,${lib.getExe bash},g" \
+      -e "s,\bbat\b,${lib.getExe bat},g" \
+      -e "s,\bcat\b,${lib.getExe' coreutils "cat"},g" \
+      -e "s,\bcut\b,${lib.getExe' coreutils "cut"},g" \
+      -e "s,\bhead\b,${lib.getExe' coreutils "head"},g" \
+      -e "s,\buniq\b,${lib.getExe' coreutils "uniq"},g" \
+      -e "s,\bcolumn\b,${lib.getExe' util-linux "column"},g" \
+      -e "s,\bgrep\b,${lib.getExe gnugrep},g" \
+      -e "s,\bsed\b,${lib.getExe gnused},g" \
+      -e "s,\bxargs\b,${lib.getExe' findutils "xargs"},g" \
+      -e "s,\bxdg-open\b,${lib.getExe' xdg-utils "xdg-open"},g" \
+      -e "s,\bzsh\b,${lib.getExe zsh},g" \
+      -e "/display-message\|fzf-git-\$o-widget\|\burl=\|\$remote_url =~ /!s,\bgit\b,${lib.getExe git},g" \
+      -e "s,__fzf_git=.*BASH_SOURCE.*,__fzf_git=$out/share/fzf-git-sh/fzf-git.sh," \
       -e "/__fzf_git=.*readlink.*/d" \
       fzf-git.sh
 
     sed -i \
-      -e "s,\bbash\b,${bash}/bin/bash," \
-      -e "s,\''$fzf_git_sh_path\b,$out/share/${pname}," \
+      -e "s,\bbash\b,${lib.getExe bash},g" \
+      -e "s,\''$fzf_git_sh_path\b,$out/share/fzf-git-sh," \
       fzf-git.fish
+
+    sed -i \
+      -e "s,\bbash\b,${lib.getExe bash},g" \
+      -e "s,\bcat\b,${lib.getExe' coreutils "cat"},g" \
+      -e "s,__fzf_git_tmux=.*BASH_SOURCE.*,__fzf_git_tmux=$out/share/fzf-git-sh/fzf-git.tmux," \
+      -e "s,__fzf_git=.*/fzf-git.sh\$,__fzf_git=$out/share/fzf-git-sh/fzf-git.sh," \
+      -e "/__fzf_git_tmux=.*readlink.*/d" \
+      fzf-git.tmux
   '';
 
   installPhase = ''
-    install -D fzf-git.sh $out/share/${pname}/fzf-git.sh
-    install -D fzf-git.fish $out/share/${pname}/fzf-git.fish
+    install -D fzf-git.sh $out/share/fzf-git-sh/fzf-git.sh
+    install -D fzf-git.fish $out/share/fzf-git-sh/fzf-git.fish
+    install -D fzf-git.tmux $out/share/fzf-git-sh/fzf-git.tmux
   '';
 
   # Smoke test
   installCheckPhase = ''
     export HOME=$(mktemp -d)
-    ${bash}/bin/bash -c "source $out/share/${pname}/fzf-git.sh"
-    ${fish}/bin/fish -c "source $out/share/${pname}/fzf-git.fish"
+    ${lib.getExe bash} -c "source $out/share/fzf-git-sh/fzf-git.sh"
+    ${lib.getExe fish} -c "source $out/share/fzf-git-sh/fzf-git.fish"
   '';
 
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
     homepage = "https://github.com/junegunn/fzf-git.sh";
-    description = "Bash, zsh and fish key bindings for Git objects, powered by fzf";
+    description = "Bash, zsh, fish and tmux key bindings for Git objects, powered by fzf";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ deejayem ];
     platforms = lib.platforms.all;
