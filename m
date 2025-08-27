From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/systemd-oomd: align DefaultMemoryPressureDurationSec with upstream systemd
Date: Wed, 27 Aug 2025 11:01:18 +0000
Message-ID: <437477.patch.1dfd24977235@nixpkgs.nixlore.dev>
In-Reply-To: <437477@nixpkgs.nixlore.dev>
References: <437477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437477/commits/1dfd249772354e4d323ec2ac59c507279b68ea36
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/oomd.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
index c69911da59a3..7a7876b76558 100644
--- a/nixos/modules/system/boot/systemd/oomd.nix
+++ b/nixos/modules/system/boot/systemd/oomd.nix
@@ -36,20 +36,6 @@ in
       '';
       type = lib.types.submodule {
         freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
-        options.DefaultMemoryPressureDurationSec = lib.mkOption {
-          type = lib.types.nonEmptyStr;
-          default = "20s";
-          description = ''
-            Sets the amount of time a unit's control group needs to have exceeded memory pressure limits before systemd-oomd will take action.
-            A unit can override this value with ManagedOOMMemoryPressureDurationSec=.
-            Memory pressure limits are defined by DefaultMemoryPressureLimit= and ManagedOOMMemoryPressureLimit=.
-            Must be set to 0, or at least 1 second. Defaults to 30 seconds when unset or 0.
-
-            See {manpage}`oomd.conf(5)` for more details.
-
-            Set to default to 20s in NixOS following the default set by Fedora.
-          '';
-        };
       };
       default = { };
       example = {
