From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/programs.onlyoffice: init module
Date: Sun, 31 May 2026 12:05:31 +0000
Message-ID: <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
In-Reply-To: <526315@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315/commits/156a0b2e84faa41250a1ff6141acf456cf5e91ff
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module integrates ONLYOFFICE DesktopEditors with the
system-wide NixOS fonts (fonts.packages), making the fonts
available within ONLYOFFICE.
---
 nixos/doc/manual/redirects.json               |  6 +++
 .../manual/release-notes/rl-2611.section.md   |  1 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/onlyoffice.md          | 16 ++++++++
 nixos/modules/programs/onlyoffice.nix         | 40 +++++++++++++++++++
 .../on/onlyoffice-desktopeditors/package.nix  | 27 ++++++++++++-
 6 files changed, 89 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/programs/onlyoffice.md
 create mode 100644 nixos/modules/programs/onlyoffice.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 9901e543a346..4e18402e64a6 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -29,6 +29,12 @@
   "module-hardware-facter-usage": [
     "index.html#module-hardware-facter-usage"
   ],
+  "module-programs-onlyoffice": [
+    "index.html#module-programs-onlyoffice"
+  ],
+  "module-programs-onlyoffice-quickstart": [
+    "index.html#module-programs-onlyoffice-quickstart"
+  ],
   "module-security-tpm2": [
     "index.html#module-security-tpm2"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b606087ef9b4..d62ffa822045 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -33,6 +33,7 @@
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
+- [onlyoffice](https://www.onlyoffice.com) is an open-source office suite which is provided as a web application and also as a desktop application known as ONLYOFFICE DesktopEditors. The [programs.onlyoffice](#opt-programs.onlyoffice.enable) NixOS module installs ONLYOFFICE DesktopEditors such that fonts installed using [fonts.packages](#opt-fonts.packages) are available within the office suite.
 
 - [Cardwire](https://github.com/OpenGamingCollective/cardwire), a GPU manager for Linux that uses eBPF+LSM hooks to control GPUs. Available as [services.cardwired](#opt-services.cardwired.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 79d0b3c8ffd1..dfb8ee76ad0e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -301,6 +301,7 @@
   ./programs/oblogout.nix
   ./programs/obs-studio.nix
   ./programs/oddjobd.nix
+  ./programs/onlyoffice.nix
   ./programs/opengamepadui.nix
   ./programs/openvpn3.nix
   ./programs/partition-manager.nix
diff --git a/nixos/modules/programs/onlyoffice.md b/nixos/modules/programs/onlyoffice.md
new file mode 100644
index 000000000000..854c25acf010
--- /dev/null
+++ b/nixos/modules/programs/onlyoffice.md
@@ -0,0 +1,16 @@
+# ONLYOFFICE DesktopEditors {#module-programs-onlyoffice}
+
+[ONLYOFFICE](https://www.onlyoffice.com) is an open-source office suite which is provided as a web application and also as a desktop application known as ONLYOFFICE DesktopEditors. This module is for ONLYOFFICE DesktopEditors.
+
+## Quickstart {#module-programs-onlyoffice-quickstart}
+
+This module installs ONLYOFFICE DesktopEditors such that fonts installed via the `fonts.packages` NixOS module are made available to ONLYOFFICE.
+
+Here's an example of a configuration:
+
+```nix
+{ config, ... }:
+{
+  programs.onlyoffice.enable = true;
+}
+```
diff --git a/nixos/modules/programs/onlyoffice.nix b/nixos/modules/programs/onlyoffice.nix
new file mode 100644
index 000000000000..dd42aa437a48
--- /dev/null
+++ b/nixos/modules/programs/onlyoffice.nix
@@ -0,0 +1,40 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.onlyoffice;
+in
+{
+  options.programs.onlyoffice = {
+    enable = lib.mkEnableOption "ONLYOFFICE Desktop Editors, an open-source office suite";
+
+    package = lib.mkPackageOption pkgs "onlyoffice-desktopeditors" { };
+
+    extraFontPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.nanum pkgs.liberation_ttf ]";
+      description = "Additional fonts to include with onlyoffice. Defaults to fonts.packages.";
+    };
+  };
+
+  config =
+    let
+      package = cfg.package.override {
+        extraFontPackages =
+          if cfg.extraFontPackages == [ ] then config.fonts.packages else cfg.extraFontPackages;
+      };
+    in
+    lib.mkIf cfg.enable {
+      environment.systemPackages = [ package ];
+    };
+
+  meta = {
+    maintainers = [ lib.maintainers.emmanuelrosa ];
+    doc = ./onlyoffice.md;
+  };
+}
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index e6dff5b8264e..8ed0e478d93a 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -3,6 +3,9 @@
   lib,
   fetchurl,
   buildFHSEnv,
+  symlinkJoin,
+  runCommand,
+  extraFontPackages ? [ ],
   # Alphabetic ordering below
   alsa-lib,
   at-spi2-atk,
@@ -65,10 +68,27 @@ let
   #
   # into `~/.local/share/fonts/`, otherwise the default template fonts, and
   # things like bullet points, will not look as expected.
+  #
+  # To make fonts packaged with Nix available to OnlyOffice, add the packages using the `extraFontPackages' attribute:
+  # (onlyoffice-desktopeditors.override { extraFontPackages = [ pkgs.font-bh-ttf ]; })
 
   # TODO: Find out which of these fonts we'd be allowed to distribute along
   #       with this package, or how to make this easier for users otherwise.
 
+  onlyoffice-fonts = symlinkJoin {
+    name = "onlyoffice-fonts";
+    paths = [ noto-fonts-cjk-sans ] ++ extraFontPackages;
+  };
+
+  fontsDir = runCommand "onlyoffice-fonts-dir" { } ''
+    font_regexp='.*\.\(ttf\|ttc\|otf\)?'
+    mkdir -p $out
+
+    find ${onlyoffice-fonts} -type l -iregex "$font_regexp" -print0 | while IFS= read -r -d "" file; do
+      cp -L --update=none "$file" $out/
+    done
+  '';
+
   runtimeLibs = lib.makeLibraryPath [
     curl
     glibc
@@ -173,14 +193,12 @@ in
 
 # In order to download plugins, OnlyOffice uses /usr/bin/curl so we have to wrap it.
 # Curl still needs to be in runtimeLibs because the library is used directly in other parts of the code.
-# Fonts are also discovered by looking in /usr/share/fonts, so adding fonts to targetPkgs will include them
 buildFHSEnv {
   inherit (derivation) pname version;
 
   targetPkgs = pkgs': [
     curl
     derivation
-    noto-fonts-cjk-sans
     libGL
   ];
 
@@ -194,6 +212,11 @@ buildFHSEnv {
         --replace-fail "/usr/bin/onlyoffice-desktopeditors" "$out/bin/onlyoffice-desktopeditors"
   '';
 
+  extraBuildCommands = ''
+    mkdir -p $out/usr/share/
+    ln -s ${fontsDir} $out/usr/share/fonts
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
