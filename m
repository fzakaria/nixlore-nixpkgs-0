From: "Daniel Hancock" <dhancock@camelot.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cosmic: add xrdb to the system path with Xwayland
Date: Sun, 20 Sep 2026 13:23:22 +0000
Message-ID: <565236.patch.b628e3531ab2@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236/commits/b628e3531ab2fc1d19f5c551e3c5cc1de8db4aae
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cosmic-comp runs `xrdb -merge` on the Xwayland display to set the X11
cursor size and theme, and looks it up on $PATH the same way it finds
xwayland, which the module already provides when
services.desktopManager.cosmic.xwayland.enable is set. Add xrdb next to it.

Assisted-by: Claude Code (Claude Opus 5)
---
 nixos/modules/services/desktop-managers/cosmic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 31578f1b7722..3bab97589c30 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -41,6 +41,9 @@ let
       # providing XWayland support? Doesn't make sense. Add `xwayland` to the
       # `corePkgs` list.
       xwayland
+      # cosmic-comp runs `xrdb -merge` on the Xwayland display to set the X11
+      # cursor size and theme; like xwayland, it is looked up on $PATH.
+      xrdb
     ];
 in
 {
