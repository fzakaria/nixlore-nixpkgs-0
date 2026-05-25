From: "Asa Paparo" <asapaparo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: create uninitialized /etc/machine-id with readonly /etc/
Date: Mon, 25 May 2026 05:52:19 +0000
Message-ID: <523894.patch.6e5b63357b8a@nixpkgs.nixlore.dev>
In-Reply-To: <523894@nixpkgs.nixlore.dev>
References: <523894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523894/commits/6e5b63357b8a0f7cf6625968a1e55d21a33b2904
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves #523878 where /etc/ is readonly and /etc/machine-id
cannot be created. Instead, /etc/machine-id is initialized to
"uninitialized" by systemd-tmpfiles in initrd and persisted in
/var/lib/nixos.
---
 nixos/modules/system/etc/etc-activation.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index c294a3a6d436..b00c25e37802 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -173,5 +173,18 @@
 
     })
 
+    (lib.mkIf (config.system.etc.overlay.enable && !config.system.etc.overlay.mutable) {
+      # Systemd requires /etc/machine-id exists or can be initialized on first
+      # boot. This file should not be part of an image or system config because
+      # it is unique to the machine, so it is initialized at first boot and
+      # persisted in the system state directory, /var/lib/nixos.
+      environment.etc."machine-id".source = lib.mkDefault "/var/lib/nixos/machine-id";
+      boot.initrd.systemd.tmpfiles.settings.machine-id."/sysroot/var/lib/nixos/machine-id".f =
+        lib.mkDefault
+          {
+            argument = "uninitialized";
+          };
+    })
+
   ];
 }
