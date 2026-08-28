From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nextcloud: replace activation script with a tmpfs mount
Date: Fri, 28 Aug 2026 09:39:17 +0000
Message-ID: <557327.patch.08f1d98fa510@nixpkgs.nixlore.dev>
In-Reply-To: <557327@nixpkgs.nixlore.dev>
References: <557327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557327/commits/08f1d98fa510b4b93267a2fd8efb55272e5cbb90
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #475305.
---
 nixos/tests/nextcloud/home-mount.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/nextcloud/home-mount.nix b/nixos/tests/nextcloud/home-mount.nix
index a79f2fdd97b3..d69f1d59c92c 100644
--- a/nixos/tests/nextcloud/home-mount.nix
+++ b/nixos/tests/nextcloud/home-mount.nix
@@ -15,13 +15,10 @@ runTest (
 
     imports = [ testBase ];
 
-    nodes.nextcloud = { pkgs, ... }: {
-      system.activationScripts.nc-mock-mount = {
-        deps = [ "users" ];
-        text = ''
-          ${pkgs.coreutils}/bin/mkdir -p /mnt
-          ${pkgs.util-linux}/bin/mount -t tmpfs tmpfs /mnt
-        '';
+    nodes.nextcloud = {
+      fileSystems."/mnt" = {
+        fsType = "tmpfs";
+        device = "tmpfs";
       };
       services.nextcloud = {
         config.dbtype = "sqlite";
