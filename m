From: "Luo Chen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/network-interfaces-systemd: drop duplicate wake-on-LAN link generator
Date: Sun, 11 Oct 2026 16:30:40 +0000
Message-ID: <572878.patch.6cdbbd8619d2@nixpkgs.nixlore.dev>
In-Reply-To: <572878@nixpkgs.nixlore.dev>
References: <572878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572878/commits/6cdbbd8619d2297fd81da4b55f614d25bdcd1179
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wakeOnLan .link generator added in 4dd357b322 duplicates what the
shared generator in network-interfaces.nix already covers for both
backends, and sets matchConfig.name — not a valid [Match] key for .link
files (interface names are matched via OriginalName= per systemd.link(5)),
so udevd logs "Unknown key 'name' in section [Match], ignoring" on every
(re)load.

The shared generator emits the correct OriginalName= and the same
WakeOnLan= policy, so this block is redundant; removing it only silences
the warning.

Fixes #572877

Signed-off-by: Luo Chen <luochen1990@gmail.com>
---
 nixos/modules/tasks/network-interfaces-systemd.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index d6568b85512e..b4f4332de96f 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -80,12 +80,6 @@ let
 
   interfaceNetworks = mkMerge (
     forEach interfaces (i: {
-      links = mkIf i.wakeOnLan.enable {
-        "40-${i.name}" = {
-          matchConfig.name = i.name;
-          linkConfig.WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
-        };
-      };
       netdevs = mkIf i.virtual {
         "40-${i.name}" = {
           netdevConfig = {
