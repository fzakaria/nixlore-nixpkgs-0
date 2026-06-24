From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: 4.7.1 -> 4.8.0
Date: Wed, 24 Jun 2026 10:56:29 +0000
Message-ID: <534896.patch.964bb691c463@nixpkgs.nixlore.dev>
In-Reply-To: <534896@nixpkgs.nixlore.dev>
References: <534896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534896/commits/964bb691c46316565acfb58a95bb7c0f4557523e
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fish-shell/fish-shell/releases/tag/4.8.0
Diff: https://github.com/fish-shell/fish-shell/compare/4.7.1...4.8.0
---
 pkgs/by-name/fi/fish/nix-darwin-path.patch | 16 ++++++++--------
 pkgs/by-name/fi/fish/package.nix           |  6 +++---
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fi/fish/nix-darwin-path.patch b/pkgs/by-name/fi/fish/nix-darwin-path.patch
index 8e92dcf1e9ce..cca5b1ccd81d 100644
--- a/pkgs/by-name/fi/fish/nix-darwin-path.patch
+++ b/pkgs/by-name/fi/fish/nix-darwin-path.patch
@@ -1,12 +1,12 @@
 diff --git a/share/config.fish b/share/config.fish
-index 73148ac25..1964e30be 100644
+index b246916a5..05252c35f 100644
 --- a/share/config.fish
 +++ b/share/config.fish
-@@ -175,6 +175,7 @@ and __fish_set_locale
+@@ -132,6 +132,7 @@ and __fish_set_locale
+ # This used to be in etc/config.fish - keep it here to keep the semantics
  #
- if status --is-login
-     if command -sq /usr/libexec/path_helper
-+        and not set -q __NIX_DARWIN_SET_ENVIRONMENT_DONE
-         __fish_macos_set_env PATH /etc/paths '/etc/paths.d'
-         if test -n "$MANPATH"
-             __fish_macos_set_env MANPATH /etc/manpaths '/etc/manpaths.d'
+ if status is-login && command -sq /usr/libexec/path_helper
++    and not set -q __NIX_DARWIN_SET_ENVIRONMENT_DONE
+     __fish_macos_set_env PATH /etc/paths '/etc/paths.d'
+     if test -n "$MANPATH"
+         __fish_macos_set_env MANPATH /etc/manpaths '/etc/manpaths.d'
diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index a991b9b5683c..300538248ede 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -150,13 +150,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fish";
-  version = "4.7.1";
+  version = "4.8.0";
 
   src = fetchFromGitHub {
     owner = "fish-shell";
     repo = "fish-shell";
     tag = finalAttrs.version;
-    hash = "sha256-u0mBdWkxP4zI6NUhJ0LJrEDrbAAfTDi8IapsWWC9yWc=";
+    hash = "sha256-ttjLM1uBY8sL+jVcxdHUnHYlRFe5jGjnkgBLy17qGso=";
   };
 
   env = {
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src patches;
-    hash = "sha256-d4YA9fnDQyfyK675nP+tiTqJ1o2jqjwPHU1trXd8MCA=";
+    hash = "sha256-w8MuabpZ5ronQL3iaXbLErxPlTe1Mg8OsRb5foR59II=";
   };
 
   patches = [
