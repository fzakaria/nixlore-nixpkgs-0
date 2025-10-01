From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/systemd: implement systemd.globalEnvironment in terms of systemd.settings.Manager.DefaultEnvironment
Date: Wed, 01 Oct 2025 13:18:12 +0000
Message-ID: <447729.patch.ecadb7151e6f@nixpkgs.nixlore.dev>
In-Reply-To: <447729@nixpkgs.nixlore.dev>
References: <447729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447729/commits/ecadb7151e6fa7edd1d55370d6a66825816fddb3
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do the same for systemd.managerEnvironment and systemd.Manager.ManagerEnvironment
---
 nixos/lib/systemd-lib.nix             | 2 +-
 nixos/modules/system/boot/systemd.nix | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 03d0705b3e92..3585b9e46a05 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -766,7 +766,7 @@ rec {
       ''
       + (
         let
-          env = cfg.globalEnvironment // def.environment;
+          env = def.environment;
         in
         concatMapStrings (
           n:
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index e010181eba13..9204a39ae352 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -692,6 +692,9 @@ in
       ) "${builtins.concatStringsSep ":" config.boot.extraSystemdUnitPaths}:";
     };
     systemd.settings.Manager = {
+      DefaultEnvironment = lib.concatStringsSep " " (
+        lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.globalEnvironment
+      );
       ManagerEnvironment = lib.concatStringsSep " " (
         lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.managerEnvironment
       );
