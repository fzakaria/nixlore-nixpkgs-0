From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/networkmanager: reword ensureProfiles ordering release note
Date: Mon, 07 Dec 2026 13:05:35 +0000
Message-ID: <598758.patch.9bb189b54f08@nixpkgs.nixlore.dev>
In-Reply-To: <598758@nixpkgs.nixlore.dev>
References: <598758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598758/commits/9bb189b54f08a933f5a27f997c35c7d6ee28689d
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index e3bcf4977316..a67d916f9333 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,7 +22,7 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
-- `NetworkManager-ensure-profiles.service`, which writes [](#opt-networking.networkmanager.ensureProfiles.profiles), now runs before `NetworkManager.service` instead of after it, so `network-online.target` waits for declarative profiles as it does for profiles in `/etc`. Customizations of this unit that need NetworkManager to be running, such as `nmcli` calls in its `postStart` or `after = [ "NetworkManager.service" ]` (which now forms an ordering cycle), should move to a separate unit ordered after `NetworkManager.service`.
+- `NetworkManager-ensure-profiles.service`, which writes [](#opt-networking.networkmanager.ensureProfiles.profiles), now runs before `NetworkManager.service` instead of after it, so `network-online.target` waits for declarative profiles like it does for profiles in `/etc`. Remove any `systemd.services.NetworkManager-ensure-profiles.after = [ "NetworkManager.service" ]` from your configuration: it now forms an ordering cycle. Move `nmcli` calls in this unit's `postStart` to a separate unit ordered after `NetworkManager.service`.
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
