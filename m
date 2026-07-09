From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 03:26:04 +0000
Message-ID: <539810.patch.71dadf01228a@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810/commits/71dadf01228ac9d70d8c01c96cf8acd73481cd05
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/cosmic.nix      | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 98bc4b933500..e9b80ada57d4 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -165,15 +165,17 @@ in
     networking.networkmanager.enable = lib.mkDefault true;
     services.acpid.enable = lib.mkDefault true;
     services.avahi.enable = lib.mkDefault true;
-    services.gnome.gnome-keyring.enable = lib.mkDefault true;
+    services.gnome.gnome-keyring.enable = lib.mkDefault (lib.versionOlder lib.version "26.11");
+    services.gnome.gcr-ssh-agent.enable = lib.mkDefault true;
+    services.oo7.enable = lib.mkDefault (lib.versionAtLeast lib.version "26.11");
     services.gvfs.enable = lib.mkDefault true;
     services.orca.enable = lib.mkDefault (notExcluded pkgs.orca);
     services.power-profiles-daemon.enable = lib.mkDefault (
       !config.hardware.system76.power-daemon.enable
     );
 
-    warnings = lib.optionals (cfg.showExcludedPkgsWarning && excludedCorePkgs != [ ]) [
-      ''
+    warnings = [
+      (lib.mkIf (cfg.showExcludedPkgsWarning && excludedCorePkgs != [ ]) ''
         The `environment.cosmic.excludePackages` option was used to exclude some
         packages from the environment which also includes some packages that the
         maintainers of the COSMIC DE deem necessary for the COSMIC DE to start
@@ -186,7 +188,19 @@ in
 
         You can stop this warning from appearing by setting the option
         `services.desktopManager.cosmic.showExcludedPkgsWarning` to `false`.
-      ''
+      '')
+
+      (lib.mkIf (config.services.gnome.gnome-keyring.enable) ''
+        The Secret Service provider used by COSMIC `gnome-keyring` has been
+        replaced by `oo7` starting with 26.11.
+
+        You can migrate to this new service by setting the option
+        `services.gnome.gnome-keyring.enable` to `false` and `services.oo7.enable`
+        to `true`.
+
+        After the migration has been completed (which hapens on first login),
+        `gnome-keyring` will no longer be able to read the current keyring.
+      '')
     ];
   };
 }
