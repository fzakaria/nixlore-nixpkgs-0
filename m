From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: set strict error handling in installer script
Date: Wed, 18 Mar 2026 21:28:39 +0000
Message-ID: <501155.patch.b62dba13c627@nixpkgs.nixlore.dev>
In-Reply-To: <501155@nixpkgs.nixlore.dev>
References: <501155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501155/commits/b62dba13c627e1fea020a4e0854988536ca2f1a5
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if `boot.loader.systemd-boot.extraInstallCommands`
was non-empty, errors from `systemdBootBuilder` would be ignored.
---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 2b2fc7194e45..28ba374272f3 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -102,6 +102,7 @@ let
 
   finalSystemdBootBuilder = pkgs.writeScript "install-systemd-boot.sh" ''
     #!${pkgs.runtimeShell}
+    set -euo pipefail
     ${systemdBootBuilder}/bin/systemd-boot "$@"
     ${cfg.extraInstallCommands}
   '';
