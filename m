From: "Christian Harke" <christian@harke.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages.hid-fanatecff: add `games` group for granting access to devices
Date: Fri, 04 Dec 2026 23:24:00 +0000
Message-ID: <597714.patch.0956fbc302dc@nixpkgs.nixlore.dev>
In-Reply-To: <597714@nixpkgs.nixlore.dev>
References: <597714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597714/commits/0956fbc302dc338e76251d000a528a813deb4551
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 nixos/modules/hardware/hid-fanatecff.nix          | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 805eb4ed11e9..46d3b5bf776d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,10 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- `linuxPackages.hid-fanatecff` was updated to 0.3.0. See the [upstream release notes](https://github.com/gotzl/hid-fanatecff/releases/tag/0.3.0) for details.
+  - Direct access to Fanatec devices is limited to members of the `games` group; before, every user had it. Some games need this access, for example for force feedback through Proton's HIDRAW mode. [](#opt-hardware.hid-fanatecff.enable) creates the group; add your user with `users.users.<name>.extraGroups = [ "games" ]`.
+  - Scripts and third-party tools that read the wheel rim type, control the wheel rim LEDs or select a tuning menu slot may stop working or select the wrong slot, because the driver changed how it exposes these settings. Games and LEDs controlled through the Fanatec SDK are not affected.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
diff --git a/nixos/modules/hardware/hid-fanatecff.nix b/nixos/modules/hardware/hid-fanatecff.nix
index b227eff5fb3c..3a31fff2215f 100644
--- a/nixos/modules/hardware/hid-fanatecff.nix
+++ b/nixos/modules/hardware/hid-fanatecff.nix
@@ -7,10 +7,11 @@ let
 in
 {
   options.hardware.hid-fanatecff = {
-    enable = mkEnableOption "hid-fanatecff, a Linux kernel driver that aims to add support for Fanatec devices";
+    enable = mkEnableOption "hid-fanatecff, a Linux kernel driver that aims to add support for Fanatec devices. Members of the `games` group get access to the devices";
   };
 
   config = mkIf cfg.enable {
+    users.groups.games = { };
     boot.extraModulePackages = [ hid-fanatecff ];
     services.udev.packages = [ hid-fanatecff ];
   };
