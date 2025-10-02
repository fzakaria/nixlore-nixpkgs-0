From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfce4-settings: add withXrandr option
Date: Thu, 02 Oct 2025 11:31:40 +0000
Message-ID: <447971.patch.103d641f51c5@nixpkgs.nixlore.dev>
In-Reply-To: <447971@nixpkgs.nixlore.dev>
References: <447971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447971/commits/103d641f51c5ab7d254f447c8ca5bd1bb4d6e1a1
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/xfce4-settings/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
index 71680b8beaad..46a1ac5cc5e3 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
@@ -13,6 +13,7 @@
   libxfce4ui,
   libxfce4util,
   libxklavier,
+  withXrandr ? true,
   upower,
   # Disabled by default on upstream and actually causes issues:
   # https://gitlab.xfce.org/xfce/xfce4-settings/-/issues/222
@@ -57,6 +58,7 @@ mkXfceDerivation {
   configureFlags = [
     "--enable-pluggable-dialogs"
     "--enable-sound-settings"
+    (lib.enableFeature withXrandr "xrandr")
   ]
   ++ lib.optionals withUpower [ "--enable-upower-glib" ]
   ++ lib.optionals withColord [ "--enable-colord" ];
