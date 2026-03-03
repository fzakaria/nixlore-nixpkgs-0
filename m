From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kavita: fix option renaming
Date: Tue, 03 Mar 2026 04:29:39 +0000
Message-ID: <496085.patch.f4a017bf1230@nixpkgs.nixlore.dev>
In-Reply-To: <496085@nixpkgs.nixlore.dev>
References: <496085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496085/commits/f4a017bf12309b87809757f9eab6a98009f7e8ab
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An incorrect semantic change is hidden in typo fixes in #495442.  This
patch reverts that.
---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 +-
 nixos/modules/services/web-apps/kavita.nix        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index fbf696d51d21..4a6081ea0561 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -708,7 +708,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
   The port can be specified in [`services.nextcloud.config.dbhost`](#opt-services.nextcloud.config.dbhost).
 
 - `services.kavita` now uses the free-form option `services.kavita.settings` for the application settings file.
-  The options `services.kavita.ipAddresses` and `services.kavita.port` now exist at `services.kavita.settings.IpAddresses`
+  The options `services.kavita.ipAdresses` and `services.kavita.port` now exist at `services.kavita.settings.IpAddresses`
   and `services.kavita.settings.IpAddresses`. The file at `services.kavita.tokenKeyFile` now needs to contain a secret with
   512+ bits instead of 128+ bits.
 
diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index 6196fd15f9b3..bd42fb0885b3 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -15,12 +15,12 @@ in
 {
   imports = [
     (lib.mkChangedOptionModule
-      [ "services" "kavita" "ipAddresses" ]
+      [ "services" "kavita" "ipAdresses" ]
       [ "services" "kavita" "settings" "IpAddresses" ]
       (
         config:
         let
-          value = lib.getAttrFromPath [ "services" "kavita" "ipAddresses" ] config;
+          value = lib.getAttrFromPath [ "services" "kavita" "ipAdresses" ] config;
         in
         lib.concatStringsSep "," value
       )
