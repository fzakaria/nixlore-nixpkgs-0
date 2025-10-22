From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kubo: add Mounts.FuseAllowOther setting for better documentation of the default value
Date: Wed, 22 Oct 2025 15:37:11 +0000
Message-ID: <454579.patch.c327578e0963@nixpkgs.nixlore.dev>
In-Reply-To: <454579@nixpkgs.nixlore.dev>
References: <454579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454579/commits/c327578e096354e92f1957b1357daf7274e5e4ea
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Mounts.FuseAllowOther` setting could be used before to override the default but it was not obvious that the default was `true`.

Since this option is irrelevant if the `--mount` flag isn't passed to the daemon (the `autoMount` NixOS option is set to false) the Kubo daemon ignores this setting in this case. This means enabling this option conditionally or not makes no difference in practice, so it might as well be enabled all the time.
---
 nixos/modules/services/network-filesystems/kubo.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
index 87d83971c706..9f3d4cb0e88a 100644
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -242,6 +242,12 @@ in
               default = "/mfs";
               description = "Where to mount the MFS namespace to";
             };
+
+            Mounts.FuseAllowOther = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = "Allow all users to access the FUSE mount points";
+            };
           };
         };
         description = ''
@@ -369,10 +375,6 @@ in
     systemd.packages =
       if cfg.autoMount then [ cfg.package.systemd_unit ] else [ cfg.package.systemd_unit_hardened ];
 
-    services.kubo.settings = lib.mkIf cfg.autoMount {
-      Mounts.FuseAllowOther = lib.mkDefault true;
-    };
-
     systemd.services.ipfs = {
       path = [
         "/run/wrappers"
