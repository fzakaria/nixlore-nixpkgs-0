From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfire-with-plugins: Fix nixosTests.mate-wayland eval
Date: Sat, 22 Nov 2025 06:30:24 +0000
Message-ID: <463936.patch.6493795ce327@nixpkgs.nixlore.dev>
In-Reply-To: <463936@nixpkgs.nixlore.dev>
References: <463936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463936/commits/6493795ce32737280ac4e70deed274ceb351a23d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: attribute 'man' missing

ref: c241c7eb266dd4a4d7c2d33e96faa62e62ea9858
---
 pkgs/applications/window-managers/wayfire/wrapper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/wayfire/wrapper.nix b/pkgs/applications/window-managers/wayfire/wrapper.nix
index ae6866b6c44c..43831003b6e6 100644
--- a/pkgs/applications/window-managers/wayfire/wrapper.nix
+++ b/pkgs/applications/window-managers/wayfire/wrapper.nix
@@ -31,6 +31,7 @@ symlinkJoin {
   };
 
   meta = wayfire.meta // {
+    outputsToInstall = [ "out" ];
     # To prevent builds on hydra
     hydraPlatforms = [ ];
     # prefer wrapper over the package
