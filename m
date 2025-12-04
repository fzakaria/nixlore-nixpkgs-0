From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: move nautilus to dbus package
Date: Thu, 04 Dec 2025 09:34:56 +0000
Message-ID: <467785.patch.b6f1e6cdb6c8@nixpkgs.nixlore.dev>
In-Reply-To: <467785@nixpkgs.nixlore.dev>
References: <467785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467785/commits/b6f1e6cdb6c85f37da2e9ec8f2f86da9d2432f3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 053ff893fa38d747c073c005b0c356fd3e4edce9)
---
 nixos/modules/programs/wayland/niri.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index b571326acd9b..58b36fe42ab8 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -23,9 +23,10 @@ in
       {
         environment.systemPackages = [
           cfg.package
-        ]
+        ];
+
         # Required for xdg-desktop-portal-gnome's FileChooser to work properly
-        ++ lib.optionals cfg.useNautilus [
+        services.dbus.packages = lib.mkIf cfg.useNautilus [
           pkgs.nautilus
         ];
 
