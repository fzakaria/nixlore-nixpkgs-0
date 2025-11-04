From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/top-level/impure*: use XDG_CONFIG_HOME instead of ~/.config
Date: Tue, 04 Nov 2025 08:11:16 +0000
Message-ID: <458378.patch.5715af09ad9f@nixpkgs.nixlore.dev>
In-Reply-To: <458378@nixpkgs.nixlore.dev>
References: <458378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458378/commits/5715af09ad9f5e2158404a140010654b16ef8f41
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md |  2 ++
 doc/using/configuration.chapter.md   |  2 +-
 doc/using/overlays.chapter.md        |  2 +-
 pkgs/top-level/impure-overlays.nix   |  6 ++++--
 pkgs/top-level/impure.nix            | 11 ++++-------
 5 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index d7722df1ee37..0145d3210615 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -408,6 +408,8 @@
 
 - All databases of the MySQL family – `mysql`, `mariadb` and `percona` – now provide a client-only package `client` sub-attribute. Use the `<dbname>.client` package if the server components are not needed. The main package continues to ship the client binaries as well.
 
+- Impure config (`config.nix`) and overlays (`overlays.nix` and `overlays/*.nix`) are now detectable under `$XDG_CONFIG_HOME/nixpkgs`, respecting user's choice of `$XDG_CONFIG_HOME` (falls back to `~/.config` if unset).
+
 - `mozc` has been split into `mozc`, `ibus-mozc` and `emacs-mozc`. The `ibus-mozc` package replaces the previous `ibus-engines.mozc` alias.
 
 - Package-URL (PURL, https://github.com/package-url/purl-spec) metadata identifier has been added for `fetchgit`, `fetchpypi`, `fetchFromGithub` fetchers and to `buildPerlPackage`.
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 262fd04e4a22..403f7bbc38b4 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -20,7 +20,7 @@ All this is checked during evaluation already, and the check includes any packag
 In particular, all build-time dependencies are checked.
 :::
 
-A user's Nixpkgs configuration is stored in a user-specific configuration file located at `~/.config/nixpkgs/config.nix`. For example:
+A user's Nixpkgs configuration is stored in a user-specific configuration file located at `$XDG_CONFIG_HOME/nixpkgs/config.nix` (if `$XDG_CONFIG_HOME` is unset or empty, the search will fall back to `~/.config/nixpkgs/config.nix`). For example:
 
 ```nix
 { allowUnfree = true; }
diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index c9b631500e78..a42ac009e3fb 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -26,7 +26,7 @@ The list of overlays is determined as follows.
 
     See the [section on `NIX_PATH`](https://nixos.org/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
 
-3.  If one of `~/.config/nixpkgs/overlays.nix` and `~/.config/nixpkgs/overlays/` exists, then we look for overlays at that path, as described below. It is an error if both exist.
+3.  If one of `$XDG_CONFIG_HOME/nixpkgs/overlays.nix` and `$XDG_CONFIG_HOME/nixpkgs/overlays/` exists (if `$XDG_CONFIG_HOME` is unset or empty, the search falls back to `~/.config/nixpkgs/overlays.nix` or `~/.config/nixpkgs/overlays/` respectively), then we look for overlays at that path, as described below. It is an error if both exist.
 
 If we are looking for overlays at a path, then there are two cases:
 
diff --git a/pkgs/top-level/impure-overlays.nix b/pkgs/top-level/impure-overlays.nix
index 3d0c6831b919..c50eaf8a3f1d 100644
--- a/pkgs/top-level/impure-overlays.nix
+++ b/pkgs/top-level/impure-overlays.nix
@@ -11,11 +11,13 @@ let
     in
     if res.success then res.value else def;
   homeDir = builtins.getEnv "HOME";
+  xdgConfigHomeVar = builtins.getEnv "XDG_CONFIG_HOME";
+  xdgConfigHome = if xdgConfigHomeVar != "" then xdgConfigHomeVar else homeDir + "/.config";
 
   isDir = path: builtins.pathExists (path + "/.");
   pathOverlays = try (toString <nixpkgs-overlays>) "";
-  homeOverlaysFile = homeDir + "/.config/nixpkgs/overlays.nix";
-  homeOverlaysDir = homeDir + "/.config/nixpkgs/overlays";
+  homeOverlaysFile = xdgConfigHome + "/nixpkgs/overlays.nix";
+  homeOverlaysDir = xdgConfigHome + "/nixpkgs/overlays";
   overlays =
     path:
     # check if the path is a directory or a file
diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index b1371e5fef8e..ada4820c36f1 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -3,12 +3,6 @@
   for the meaning of each argument.
 */
 
-let
-
-  homeDir = builtins.getEnv "HOME";
-
-in
-
 {
   # We put legacy `system` into `localSystem`, if `localSystem` was not passed.
   # If neither is passed, assume we are building packages on the current
@@ -26,8 +20,11 @@ in
   # $HOME/.config/nixpkgs/config.nix.
   config ?
     let
+      homeDir = builtins.getEnv "HOME";
+      xdgConfigHomeVar = builtins.getEnv "XDG_CONFIG_HOME";
+      xdgConfigHome = if xdgConfigHomeVar != "" then xdgConfigHomeVar else homeDir + "/.config";
       configFile = builtins.getEnv "NIXPKGS_CONFIG";
-      configFile2 = homeDir + "/.config/nixpkgs/config.nix";
+      configFile2 = xdgConfigHome + "/nixpkgs/config.nix";
       configFile3 = homeDir + "/.nixpkgs/config.nix"; # obsolete
     in
     if configFile != "" && builtins.pathExists configFile then
