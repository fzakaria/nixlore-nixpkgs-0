From: "Chenxin Yan" <yanchenxin2004@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/dhcpcd: enable polkit with systemd-resolved
Date: Sat, 03 Oct 2026 23:52:48 +0000
Message-ID: <569997.patch.1e639b18547f@nixpkgs.nixlore.dev>
In-Reply-To: <569997@nixpkgs.nixlore.dev>
References: <569997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569997/commits/1e639b18547f6c6fb33504097747d2864ec10d7c
X-GitHub-Login: chenxin-yan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dhcpcd runs as the unprivileged "dhcpcd" user and sets per-link DNS
through systemd-resolved's D-Bus API. The polkit rules allowing this were
added in #370971, but the module never enabled polkit, which is off by
default. On hosts without polkit (e.g. headless servers) every lease
logged "Failed to set DNS configuration: Access denied" and resolved
received no DNS servers.

Enable polkit by default when resolved is enabled, so the rules take
effect.

Fixes #569970

Assisted-by: pi (claude-opus-5-5)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/services/networking/dhcpcd.nix      | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01a6fca7eee8..65c0203109c5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -327,6 +327,8 @@
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
+- [`security.polkit.enable`](#opt-security.polkit.enable) now defaults to `true` when dhcpcd and [`services.resolved`](#opt-services.resolved.enable) are both enabled. dhcpcd needs polkit to pass DNS servers from DHCP and router advertisements to systemd-resolved; without it they were silently dropped.
+
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
 
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 614ee08b0c31..b2d534abccf8 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -411,6 +411,10 @@ in
       /run/current-system/systemd/bin/systemctl reload dhcpcd.service
     '';
 
+    # dhcpcd runs unprivileged and sets per-link DNS via resolved's D-Bus API,
+    # which is only allowed by the polkit rules below.
+    security.polkit.enable = lib.mkIf config.services.resolved.enable (lib.mkDefault true);
+
     security.polkit.extraConfig = lib.mkMerge [
       (lib.mkIf config.services.resolved.enable ''
         polkit.addRule(function(action, subject) {
