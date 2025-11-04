From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.physlock: lock on suspend-then-hibernate
Date: Tue, 04 Nov 2025 10:16:13 +0000
Message-ID: <458406.patch.6e01edcab52d@nixpkgs.nixlore.dev>
In-Reply-To: <458406@nixpkgs.nixlore.dev>
References: <458406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458406/commits/6e01edcab52d2ef0d5755f6c5d5350046a780cf4
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/178478
---
 nixos/modules/services/security/physlock.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/physlock.nix b/nixos/modules/services/security/physlock.nix
index a5674f75f1bf..04f86fbe0110 100644
--- a/nixos/modules/services/security/physlock.nix
+++ b/nixos/modules/services/security/physlock.nix
@@ -121,6 +121,7 @@ in
           wantedBy =
             lib.optional cfg.lockOn.suspend "suspend.target"
             ++ lib.optional cfg.lockOn.hibernate "hibernate.target"
+            ++ lib.optional (cfg.lockOn.hibernate || cfg.lockOn.suspend) "suspend-then-hibernate.target"
             ++ cfg.lockOn.extraTargets;
           before =
             lib.optional cfg.lockOn.suspend "systemd-suspend.service"
