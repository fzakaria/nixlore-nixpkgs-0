From: "OG_OXY" <ogoxy.yt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix(regreet.nix): Update default values to use mkDefault
Date: Mon, 03 Aug 2026 17:15:28 +0000
Message-ID: <548878.patch.71d3efbe0610@nixpkgs.nixlore.dev>
In-Reply-To: <548878@nixpkgs.nixlore.dev>
References: <548878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548878/commits/71d3efbe061079e8bea76cf1e79e950073268521
X-GitHub-Login: OG-OXY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs/nixos/modules/services/display-managers/regreet.nix Ty@NixOS:~/N/Master on 🌿  [🗑️📝] ]† ❯ nh os switch .
> Building NixOS configuration
warning: Git tree '/home/ty/NixOS/Master' is dirty
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-nixos-26.11.20260802.6438090'
         whose name attribute is located at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-26.11.20260802.6438090'
         at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/nixos/modules/system/activation/top-level.nix:63:7:
           62|       allowSubstitutes = false;
           63|       buildCommand = systemBuilder;
             |       ^
           64|

       … while evaluating the option `environment.etc."greetd/regreet.toml".source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.displayManager.regreet.settings.GTK.theme_name' has conflicting definition values:
       - In `/nix/store/xd1c5spp6yirhrkvrrr72k5v8bk6kwjx-source/config.nix': "Adwaita-dark"
       - In `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source/nixos/modules/services/display-managers/regreet.nix': "Adwaita"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
┏━ 1 Errors:
┃ error:
┃        … while calling the 'derivationStrict' builtin
┃          at «nix-internal»/derivation-internal.nix:37:12:
┃            36|
┃            37|   strict = derivationStrict drvAttrs;
┃              |            ^
┃            38|
┃
┃        … while evaluating derivation 'nixos-system-nixos-26.11.20260802.6438090'
┃          whose name attribute is located at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/pkgs/stdenv/generic/make-derivation.nix:…
┃
┃        … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-26.11.20260802.6438090'
┃          at «github:nixos/nixpkgs/643809054d65fdd466a63e3155b8c498cb483c04?narHash=sha256-vUfIeBEfpbAfZ5zjgIkYk7eHBeVfCYVjLbWnMkseYnk%3D»/nixos/modules/system/activation/top-level.nix:63:7:
┃            62|       allowSubstitutes = false;
┃            63|       buildCommand = systemBuilder;
┃              |       ^
┃            64|
┃
┃        … while evaluating the option `environment.etc."greetd/regreet.toml".source':
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: The option `services.displayManager.regreet.settings.GTK.theme_name' has conflicting definition values:
┃        - In `/nix/store/xd1c5spp6yirhrkvrrr72k5v8bk6kwjx-source/config.nix': "Adwaita-dark"
┃        - In `/nix/store/2a2yjwdqfc0hrfhjpx5fny4fl5fmdgbx-source/nixos/modules/services/display-managers/regreet.nix': "Adwaita"
┃        Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 11:27:12 after 10s
Error:
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:1044
---
 .../services/display-managers/regreet.nix        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
index 6ad452badbc6..2f980d225925 100644
--- a/nixos/modules/services/display-managers/regreet.nix
+++ b/nixos/modules/services/display-managers/regreet.nix
@@ -33,7 +33,7 @@ in
 
     settings = lib.mkOption {
       type = settingsFormat.type;
-      default = { };
+      default = lib.mkDefault { };
       description = ''
         ReGreet configuration file. Refer
         <https://github.com/rharish101/ReGreet/blob/main/regreet.sample.toml>
@@ -43,7 +43,7 @@ in
 
     cageArgs = lib.mkOption {
       type = lib.types.listOf lib.types.str;
-      default = [
+      default = lib.mkDefault [
         "-s"
         "-d"
       ];
@@ -58,7 +58,7 @@ in
 
     extraCss = lib.mkOption {
       type = lib.types.either lib.types.path lib.types.lines;
-      default = "";
+      default = lib.mkDefault "";
       description = ''
         Extra CSS rules to apply on top of the GTK theme. Refer to
         [GTK CSS Properties](https://docs.gtk.org/gtk4/css-properties.html) for
@@ -75,7 +75,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Adwaita";
+        default = lib.mkDefault "Adwaita";
         description = ''
           Name of the theme to use for regreet.
         '';
@@ -91,7 +91,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Adwaita";
+        default = lib.mkDefault "Adwaita";
         description = ''
           Name of the icon theme to use for regreet.
         '';
@@ -107,7 +107,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Cantarell";
+        default = lib.mkDefault "Cantarell";
         description = ''
           Name of the font to use for regreet.
         '';
@@ -115,7 +115,7 @@ in
 
       size = lib.mkOption {
         type = lib.types.ints.positive;
-        default = 16;
+        default = lib.mkDefault 16;
         description = ''
           Size of the font to use for regreet.
         '';
@@ -131,7 +131,7 @@ in
 
       name = lib.mkOption {
         type = lib.types.str;
-        default = "Adwaita";
+        default = lib.mkDefault "Adwaita";
         description = ''
           Name of the cursor theme to use for regreet.
         '';
