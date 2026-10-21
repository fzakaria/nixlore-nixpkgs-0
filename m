From: "rugbedbugg" <yes.par781@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/ly-lock: init module
Date: Wed, 21 Oct 2026 17:14:33 +0000
Message-ID: <576925.patch.f55ac8c5b157@nixpkgs.nixlore.dev>
In-Reply-To: <576925@nixpkgs.nixlore.dev>
References: <576925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576925/commits/f55ac8c5b1573463df5ff4cc000d7f6d1d055dcf
X-GitHub-Login: rugbedbugg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

programs.ly-lock installs ly-lock and the PAM service it authenticates with. Without the PAM service ly-lock cannot unlock the session.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/ly-lock.nix    | 24 +++++++++++++++++++
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/ly-lock.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ce079af435ae..1f3c2cd6b6cd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -53,6 +53,8 @@
 
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
 
+- [ly-lock](https://github.com/rugbedbugg/ly-lock), a Wayland lock screen that draws the login screen of the [ly](https://codeberg.org/fairyglade/ly) display manager. Available as [programs.ly-lock](#opt-programs.ly-lock.enable).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c12e7246dcf9..0a2765beab83 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -371,6 +371,7 @@
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/kanshi.nix
   ./programs/wayland/labwc.nix
+  ./programs/wayland/ly-lock.nix
   ./programs/wayland/mango.nix
   ./programs/wayland/miracle-wm.nix
   ./programs/wayland/niri.nix
diff --git a/nixos/modules/programs/wayland/ly-lock.nix b/nixos/modules/programs/wayland/ly-lock.nix
new file mode 100644
index 000000000000..2043fd46daa8
--- /dev/null
+++ b/nixos/modules/programs/wayland/ly-lock.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.ly-lock;
+in
+{
+  options.programs.ly-lock = {
+    enable = lib.mkEnableOption "ly-lock, a Wayland lock screen that looks like the ly display manager";
+    package = lib.mkPackageOption pkgs "ly-lock" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # ly-lock authenticates through its own PAM service.
+    security.pam.services.ly-lock = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [ rugbedbugg ];
+}
