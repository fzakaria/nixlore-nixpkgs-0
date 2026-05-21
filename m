From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n.spellcheck: init
Date: Thu, 21 May 2026 20:41:52 +0000
Message-ID: <522785.patch.af427af69066@nixpkgs.nixlore.dev>
In-Reply-To: <522785@nixpkgs.nixlore.dev>
References: <522785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522785/commits/af427af690667865190d342b8c6df35ed00c106d
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/spellcheck.nix             | 29 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../services/desktop-managers/budgie.nix      |  1 +
 .../services/desktop-managers/cosmic.nix      |  1 +
 .../services/desktop-managers/gnome.nix       |  1 +
 .../services/desktop-managers/lomiri.nix      |  1 +
 .../services/desktop-managers/pantheon.nix    |  2 ++
 .../services/desktop-managers/plasma6.nix     |  2 ++
 8 files changed, 38 insertions(+)
 create mode 100644 nixos/modules/i18n/spellcheck.nix

diff --git a/nixos/modules/i18n/spellcheck.nix b/nixos/modules/i18n/spellcheck.nix
new file mode 100644
index 000000000000..e38cd221625c
--- /dev/null
+++ b/nixos/modules/i18n/spellcheck.nix
@@ -0,0 +1,29 @@
+{
+  pkgs,
+  lib,
+  config,
+  ...
+}:
+{
+  options.i18n.spellcheck = {
+    enable = lib.mkEnableOption "additional packages for spellchecking";
+  };
+
+  config = lib.mkIf config.i18n.spellcheck.enable {
+    environment.systemPackages = [
+      pkgs.hunspellWithDicts
+      (
+        dicts:
+        lib.remove null (
+          lib.map (
+            locale:
+            let
+              attr = lib.head (lib.splitString "." locale);
+            in
+            dicts."${attr}-large" or dicts.${attr} or null
+          ) config.i18n.supportedLocales
+        )
+      )
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6995f3ba1ed2..8922849b71e9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -140,6 +140,7 @@
   ./i18n/input-method/kime.nix
   ./i18n/input-method/nabi.nix
   ./i18n/input-method/uim.nix
+  ./i18n/spellcheck.nix
   ./image/images.nix
   ./installer/tools/tools.nix
   ./misc/assertions.nix
diff --git a/nixos/modules/services/desktop-managers/budgie.nix b/nixos/modules/services/desktop-managers/budgie.nix
index 29bdb469d7f1..67390ae80584 100644
--- a/nixos/modules/services/desktop-managers/budgie.nix
+++ b/nixos/modules/services/desktop-managers/budgie.nix
@@ -229,6 +229,7 @@ in
       sansSerif = mkDefault [ "Noto Sans" ];
       monospace = mkDefault [ "Hack" ];
     };
+    i18n.spellcheck.enable = mkDefault true;
 
     environment.pathsToLink = [
       "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index c780a5164922..2c14c9b45e0f 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -140,6 +140,7 @@ in
       noto-fonts
       open-sans
     ];
+    i18n.spellcheck.enable = lib.mkDefault true;
 
     # Required options for the COSMIC DE
     environment.sessionVariables.X11_BASE_RULES_XML = "${config.services.xserver.xkb.dir}/rules/base.xml";
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 3747a491098f..16807f000234 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -425,6 +425,7 @@ in
       fonts.packages = removeExcluded [
         pkgs.adwaita-fonts
       ];
+      i18n.spellcheck.enable = mkDefault true;
 
       # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-48/elements/core/meta-gnome-core-shell.bst
       environment.systemPackages =
diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index a05923fd82b5..5c4a519c4eb7 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -68,6 +68,7 @@ in
       fonts.packages = with pkgs; [
         ubuntu-classic # Ubuntu is default font
       ];
+      i18n.spellcheck.enable = lib.mkDefault true;
 
       # Xwayland is partly hardcoded in Mir so it can't really be fully turned off, and it must be on PATH for X11 apps *and Lomiri's web browser* to work.
       # Until Mir/Lomiri can be properly used without it, force it on so everything behaves as expected.
diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index b9498a0adb83..e8e7eca6f9df 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -315,6 +315,8 @@ in
         monospace = [ "Roboto Mono" ];
         sansSerif = [ "Inter" ];
       };
+
+      i18n.spellcheck.enable = mkDefault true;
     })
 
     (mkIf serviceCfg.apps.enable {
diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index fd4d1e409fa3..5f74913248c4 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -257,6 +257,8 @@ in
       serif = [ "Noto Serif" ];
     };
 
+    i18n.spellcheck.enable = mkDefault true;
+
     programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-qt;
     programs.kde-pim.enable = mkDefault true;
     programs.ssh.askPassword = mkDefault "${kdePackages.ksshaskpass.out}/bin/ksshaskpass";
