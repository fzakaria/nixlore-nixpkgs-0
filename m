From: "Mateus Auler" <mateus@auler.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] git-worktree-switcher: 0.2.6 -> 0.2.8
Date: Fri, 12 Dec 2025 22:23:44 +0000
Message-ID: <470269.patch.98458e326f08@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/98458e326f0883a1700c0edabcfabed9600d0d96
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0a10081f41e1b551d1ac9b45d518bfff2755563)
---
 .../disable-update.patch                      | 22 +++++++++----------
 .../gi/git-worktree-switcher/package.nix      |  9 +++++---
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gi/git-worktree-switcher/disable-update.patch b/pkgs/by-name/gi/git-worktree-switcher/disable-update.patch
index 2763ab3a3fe1..d3b0459f8037 100644
--- a/pkgs/by-name/gi/git-worktree-switcher/disable-update.patch
+++ b/pkgs/by-name/gi/git-worktree-switcher/disable-update.patch
@@ -1,18 +1,18 @@
 diff --git a/wt b/wt
-index 60999f2..5687822 100755
+index 7166bf2..cdbebab 100755
 --- a/wt
 +++ b/wt
-@@ -27,7 +27,6 @@ help_message() {
- 	echo -e "\twt: go to the main worktree"
- 	echo -e "\twt <worktree-name>: search for worktree names and change to that directory."
+@@ -48,7 +48,6 @@ help_message() {
+ 	echo -e "\twt -i: interactively select a worktree using fzf."
+ 	echo -e "\twt list: list out all the git worktrees."
  	echo -e "\twt names: list out only the git worktree names."
 -	echo -e "\twt update: update to the latest release of worktree switcher."
  	echo -e "\twt version: show the CLI version."
  	echo -e "\twt init <shell>: print the init script for <shell>."
  	echo -e "\twt help: shows this help message."
-@@ -163,9 +162,6 @@ case "${args[0]}" in
- names)
- 	worktree_list_names
+@@ -189,9 +188,6 @@ names)
+ 	echo -e '\033[0;31mThe '\''names'\'' option is deprecated and will be removed in future versions.\033[0m' >&2
+ 	echo -e '\033[0;31mUse '\''list'\'' instead.\033[0m' >&2
  	;;
 -update)
 -	update
@@ -20,11 +20,11 @@ index 60999f2..5687822 100755
  help)
  	help_message
  	;;
-@@ -176,7 +172,6 @@ init)
+@@ -202,7 +198,6 @@ init)
  	init
  	;;
  *)
 -	auto_check_update
- 	directory=$(git worktree list --porcelain 2> /dev/null | sed -n '/'"${arg:-.}"'/{s/^worktree\s*//p;q}')
- 	;;
- esac
+ 	if [[ "$is_interactive" == true ]]; then
+ 		directory=$(git worktree list --porcelain |
+ 		awk '/worktree/ {wt=$2} /branch/ {sub("refs/heads/", "", $2); print wt " [" $2 "]"}' |
diff --git a/pkgs/by-name/gi/git-worktree-switcher/package.nix b/pkgs/by-name/gi/git-worktree-switcher/package.nix
index eed927c03043..6bd44b5b0b81 100644
--- a/pkgs/by-name/gi/git-worktree-switcher/package.nix
+++ b/pkgs/by-name/gi/git-worktree-switcher/package.nix
@@ -6,22 +6,24 @@
   installShellFiles,
   git,
   jq,
+  fzf,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-worktree-switcher";
-  version = "0.2.6";
+  version = "0.2.8";
 
   src = fetchFromGitHub {
     owner = "mateusauler";
     repo = "git-worktree-switcher";
     tag = "${finalAttrs.version}-fork";
-    hash = "sha256-vPnAXiizCU5nXce+aE2x2G5ei+7A+eBTUpxcGleSSa8=";
+    hash = "sha256-OXUVIL4bIqqxnLLwdO0+8gxCDMqA4TPvjIc2i8BeBmw=";
   };
 
   buildInputs = [
-    jq
+    fzf
     git
+    jq
   ];
 
   nativeBuildInputs = [
@@ -39,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp wt $out/bin
     wrapProgram $out/bin/wt --prefix PATH : ${
       lib.makeBinPath [
+        fzf
         git
         jq
       ]
