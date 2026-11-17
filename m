From: "Hadi Chokr" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/waydroid: use the unit from the package
Date: Tue, 17 Nov 2026 09:58:03 +0000
Message-ID: <589436.patch.3b6f3002c253@nixpkgs.nixlore.dev>
In-Reply-To: <589436@nixpkgs.nixlore.dev>
References: <589436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589436/commits/3b6f3002c253cd53a9e217c276f81ddeb20d4236
X-GitHub-Login: silver-zxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package now installs upstream's waydroid-container.service, which
matches the unit the module defined by hand. Use that instead and keep
only wantedBy, since [Install] from systemd.packages isn't applied.

Signed-off-by: Hadi Chokr <hadichokr@icloud.com>
---
 nixos/modules/virtualisation/waydroid.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
index 39a8139c085c..98b121008d2d 100644
--- a/nixos/modules/virtualisation/waydroid.nix
+++ b/nixos/modules/virtualisation/waydroid.nix
@@ -58,18 +58,10 @@ in
 
     virtualisation.lxc.enable = true;
 
-    systemd.services.waydroid-container = {
-      description = "Waydroid Container";
+    systemd.packages = [ cfg.package ];
 
-      wantedBy = [ "multi-user.target" ];
-
-      serviceConfig = {
-        Type = "dbus";
-        UMask = "0022";
-        ExecStart = "${cfg.package}/bin/waydroid container start";
-        BusName = "id.waydro.Container";
-      };
-    };
+    # [Install] sections from systemd.packages aren't applied
+    systemd.services.waydroid-container.wantedBy = [ "multi-user.target" ];
 
     systemd.tmpfiles.rules = [
       "d /var/lib/misc 0755 root root -" # for dnsmasq.leases
