From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: fix xdg portal being ignored
Date: Thu, 27 Nov 2025 08:47:42 +0000
Message-ID: <465536.patch.7bc65feef6a5@nixpkgs.nixlore.dev>
In-Reply-To: <465536@nixpkgs.nixlore.dev>
References: <465536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465536/commits/7bc65feef6a53f57473dabed055a486eb21c303c
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/niri.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index b571326acd9b..4bcf58a0e78d 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -42,10 +42,16 @@ in
         xdg.portal = {
           enable = lib.mkDefault true;
 
-          configPackages = [ cfg.package ];
-
-          config.niri = lib.mkIf (!cfg.useNautilus) {
-            "org.freedesktop.impl.portal.FileChooser" = lib.mkDefault "gtk";
+          # NOTE: `configPackages` is ignored when `xdg.portal.config.niri` is defined.
+          config.niri = {
+            default = [
+              "gnome"
+              "gtk"
+            ];
+            "org.freedesktop.impl.portal.Access" = "gtk";
+            "org.freedesktop.impl.portal.FileChooser" = lib.mkIf (!cfg.useNautilus) "gtk";
+            "org.freedesktop.impl.portal.Notification" = "gtk";
+            "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
           };
 
           # Recommended by upstream, required for screencast support
