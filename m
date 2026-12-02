From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/uwsm: keep the profile guards out of the user manager
Date: Wed, 02 Dec 2026 14:34:00 +0000
Message-ID: <596637.patch.bf31e76de032@nixpkgs.nixlore.dev>
In-Reply-To: <596637@nixpkgs.nixlore.dev>
References: <596637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596637/commits/bf31e76de032c4e6eef94166475c2d0f6a3645b9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/programs/wayland/uwsm.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
index 8ca0534d71a5..6d4b1e1dbfe7 100644
--- a/nixos/modules/programs/wayland/uwsm.nix
+++ b/nixos/modules/programs/wayland/uwsm.nix
@@ -143,6 +143,13 @@ in
         # UWSM recommends dbus broker for better compatibility
         services.dbus.implementation = "broker";
 
+        # The login shell that starts uwsm exports these guards. In the user
+        # manager, they would make the login shells of user services skip
+        # set-environment and keep the minimal PATH of their units.
+        environment.etc."xdg/uwsm/env.d/nixos".text = ''
+          export UWSM_NEVER_EXPORT_VARNAMES="''${UWSM_NEVER_EXPORT_VARNAMES}''${UWSM_NEVER_EXPORT_VARNAMES:+ }__ETC_PROFILE_DONE __NIXOS_SET_ENVIRONMENT_DONE"
+        '';
+
         # Restarting these kills the graphical session, same treatment as the
         # display-manager modules.
         systemd.user.services = lib.genAttrs sessionServices (_: {
