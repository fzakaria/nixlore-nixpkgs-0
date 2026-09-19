From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/56] linux-builder-vz: order store registration after tmpfiles
Date: Sat, 19 Sep 2026 18:28:17 +0000
Message-ID: <565007.patch.2abbaae08ad9@nixpkgs.nixlore.dev>
In-Reply-To: <565007@nixpkgs.nixlore.dev>
References: <565007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565007/commits/2abbaae08ad963aada6df3a0bcc3cbd4b37cdbbe
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While nix-store --load-db should create missing directories itself, it's
better to let tmpfiles service to prepare directories before
registration.
---
 nixos/modules/virtualisation/vm-base.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vm-base.nix b/nixos/modules/virtualisation/vm-base.nix
index 4eb949e32acb..746e344046c0 100644
--- a/nixos/modules/virtualisation/vm-base.nix
+++ b/nixos/modules/virtualisation/vm-base.nix
@@ -143,7 +143,11 @@ in
         "nix-daemon.socket"
         "nix-daemon.service"
       ];
-      after = [ "local-fs.target" ];
+      after = [
+        "local-fs.target"
+        "systemd-tmpfiles-setup.service"
+      ];
+      requires = [ "systemd-tmpfiles-setup.service" ];
       conflicts = [ "shutdown.target" ];
       restartIfChanged = false;
       serviceConfig = {
