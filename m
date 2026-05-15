From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: always emit niri.service override as drop-in
Date: Fri, 15 May 2026 11:24:35 +0000
Message-ID: <520403.patch.cd074baf4da8@nixpkgs.nixlore.dev>
In-Reply-To: <520403@nixpkgs.nixlore.dev>
References: <520403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520403/commits/cd074baf4da8755b78a5b885c3d24800e8e20892
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generateUnits only scans $pkg/{etc,lib}/systemd/user when collecting
units from systemd.packages. The nixpkgs niri package installs its unit
to lib/systemd/user, which the move-systemd-user-units fixup hook then
relocates to share/systemd/user while leaving a back-symlink, so it is
still picked up.

Niri builds that install the unit straight to share/systemd/user (such
as the upstream niri-wm/niri flake's overlay) end up without that
symlink. systemd.packages then contributes nothing for niri.service and
the asDropinIfExists default falls through to a standalone
/etc/systemd/user/niri.service containing only X-RestartIfChanged=false,
shadowing the real unit that systemd was previously loading from
/run/current-system/sw/share/systemd/user.

Force asDropin so the override is always written as
niri.service.d/overrides.conf and merged with whichever base unit
systemd resolves.

Reported-by: ShadowRZ
Link: https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4459052212
---
 nixos/modules/programs/wayland/niri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 31cc485c4e00..1716107d9fb1 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -49,6 +49,7 @@ in
           # clobbering the PATH that niri-session imported into the user
           # manager and breaking spawn actions that rely on it.
           enableDefaultPath = false;
+          overrideStrategy = "asDropin";
         };
 
         xdg.portal = {
