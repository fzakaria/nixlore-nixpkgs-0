From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: disable cloud-hypervisor on unsupported platforms
Date: Tue, 25 Aug 2026 23:35:40 +0000
Message-ID: <556564.patch.8f60e0786007@nixpkgs.nixlore.dev>
In-Reply-To: <556564@nixpkgs.nixlore.dev>
References: <556564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556564/commits/8f60e0786007f71af7dc6ccb39151e14b80efc25
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index ae854ac37cd9..862a2d1de6c5 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -570,9 +570,11 @@ in
       enableStrictShellChecks = true;
     };
 
-    systemd.services.virtchd = {
-      path = [ pkgs.cloud-hypervisor ];
-    };
+    systemd.services.virtchd =
+      lib.mkIf (lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.cloud-hypervisor)
+        {
+          path = [ pkgs.cloud-hypervisor ];
+        };
 
     systemd.services.libvirt-guests = {
       wantedBy = [ "multi-user.target" ];
