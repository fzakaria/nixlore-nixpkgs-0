From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: disable maintenance mode via environment variables
Date: Fri, 12 Jun 2026 19:22:21 +0000
Message-ID: <531122.patch.0c646e3ab595@nixpkgs.nixlore.dev>
In-Reply-To: <531122@nixpkgs.nixlore.dev>
References: <531122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531122/commits/0c646e3ab595902d8e141ebbec4b59bdc2151eee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit 011471c7f249 ("fetchgit: disable git maintenance") disabled
git's maintenance mode, but that does not affect git repositories with
submodules.

Switch to using the GIT_CONFIG_* environment variables. This is done in
a way to make the approach more generic, but also kinda not the best
("insane") so that it works with any future change, even with
`impureEnvVars`.

Maybe `git -c maintenance.auto=false` can work but I cannot figure out
how to use that here. I would prefer disabling maintenance mode in Git's
derivation itself but did not find any build-time knob to toggle that.

(cherry picked from commit 88cfc54552d5678f27d292fd75df963aecd3b357)
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index f2d36f54a2d5..5e78dcc72b84 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -123,10 +123,6 @@ fi
 init_remote(){
     local url=$1
     clean_git init --initial-branch=master
-    # Disable maintenance: it's not useful for a short-lived clone, and
-    # background maintenance causes non-deterministic builds.
-    # https://github.com/NixOS/nixpkgs/issues/524215
-    clean_git config maintenance.auto false
     clean_git remote add origin "$url"
     if [ -n "$sparseCheckout" ]; then
         git config remote.origin.partialclonefilter "blob:none"
@@ -518,6 +514,15 @@ HOME="$tmpHomePath"
 unset XDG_CONFIG_HOME
 export GIT_CONFIG_NOSYSTEM=1
 
+
+# Disable maintenance: it's not useful for a short-lived clone, and
+# background maintenance causes non-deterministic builds.
+# https://github.com/NixOS/nixpkgs/issues/524215
+export GIT_CONFIG_COUNT=$(( ${GIT_CONFIG_COUNT:-0} + 1 ))
+# Not the best but generic enough that it will work with `impureEnvVars`
+export "GIT_CONFIG_KEY_$(( GIT_CONFIG_COUNT - 1 ))=maintenance.auto"
+export "GIT_CONFIG_VALUE_$(( GIT_CONFIG_COUNT - 1 ))=false"
+
 if test -n "$builder"; then
     test -n "$out" -a -n "$url" -a -n "$rev" || usage
     if test -n "$rootDir"; then
