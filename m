From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "nixos/systemd: patch to avoid update-utmp failure with audit 4.2"
Date: Wed, 29 Jul 2026 22:29:16 +0000
Message-ID: <547227.patch.4f3ddb83536c@nixpkgs.nixlore.dev>
In-Reply-To: <547227@nixpkgs.nixlore.dev>
References: <547227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547227/commits/4f3ddb83536cb471870f53827da249ba8dd138e1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 693e3bc4155787b03d2e36523b43da32b268305c.
---
 nixos/modules/system/boot/systemd.nix | 22 +---------------------
 1 file changed, 1 insertion(+), 21 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 10dd33eac8c2..acfb213b98e0 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -259,27 +259,7 @@ in
 
   options.systemd = {
 
-    package = mkPackageOption pkgs "systemd" { } // {
-      # audit 4.2 rejects overlong values (max 15 bytes) for the kernel comm.
-      # systemd attempts to send the full 19 bytes of "systemd-update-utmp",
-      # and the systemd-update-utmp service fails to start. this patch shortens
-      # the kernel comm entry to "update-utmp".
-      # TODO: revert on staging when updating to audit 4.2.1
-      # original commit: https://github.com/linux-audit/audit-userspace/commit/d7ea98263ebdb974b383a4057856a5ec339776fc
-      # switch to truncate: https://github.com/linux-audit/audit-userspace/commit/d7ea98263ebdb974b383a4057856a5ec339776fc
-      # systemd pr: https://github.com/systemd/systemd/pull/43144
-      apply =
-        pkg:
-        pkg.overrideAttrs (prevAttrs: {
-          patches = prevAttrs.patches or [ ] ++ [
-            (pkgs.fetchpatch {
-              name = "systemd-update-utmp-shorten-comm.patch";
-              url = "https://github.com/systemd/systemd/commit/b8968c492108506952ab2748c4a44ce32fc9477c.patch";
-              hash = "sha256-d0rMssj1+cDw3+KOk8ecjqIIuBhjDixIH+7MJfC+I+M=";
-            })
-          ];
-        });
-    };
+    package = mkPackageOption pkgs "systemd" { };
 
     enableStrictShellChecks = mkEnableOption "" // {
       description = ''
