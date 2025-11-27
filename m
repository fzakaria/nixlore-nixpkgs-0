From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/firmware: simplify hardware.enableAllFirmware assertion condition
Date: Thu, 27 Nov 2025 13:57:15 +0000
Message-ID: <465613.patch.f474c6b3dd68@nixpkgs.nixlore.dev>
In-Reply-To: <465613@nixpkgs.nixlore.dev>
References: <465613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465613/commits/f474c6b3dd68b30a08c44152afb59a71cf9371b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8f1b798f6a2d53e153703a439f7d2fe80935df85)
---
 nixos/modules/hardware/all-firmware.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 0b946052b9d3..152b750edd08 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -76,7 +76,7 @@ in
     (lib.mkIf cfg.enableAllFirmware {
       assertions = [
         {
-          assertion = !cfg.enableAllFirmware || pkgs.config.allowUnfree;
+          assertion = cfg.enableAllFirmware -> pkgs.config.allowUnfree;
           message = ''
             the list of hardware.enableAllFirmware contains non-redistributable licensed firmware files.
               This requires nixpkgs.config.allowUnfree to be true.
