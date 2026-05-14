From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cpufreq: support setting epp
Date: Thu, 14 May 2026 17:17:55 +0000
Message-ID: <520153.patch.c9efb89f6eff@nixpkgs.nixlore.dev>
In-Reply-To: <520153@nixpkgs.nixlore.dev>
References: <520153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520153/commits/c9efb89f6eff0fc6d85260f7ea87fb749f6088c7
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/cpu-freq.nix | 36 +++++++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
index 34be5c3fc615..248380413056 100644
--- a/nixos/modules/tasks/cpu-freq.nix
+++ b/nixos/modules/tasks/cpu-freq.nix
@@ -34,6 +34,14 @@ in
     };
 
     cpufreq = {
+      epp = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "balance_performance";
+        description = ''
+          Configure the energy performance preference for the available CPUs.
+        '';
+      };
 
       max = mkOption {
         type = types.nullOr types.ints.unsigned;
@@ -61,11 +69,25 @@ in
   config =
     let
       governorEnable = cfg.cpuFreqGovernor != null;
+      eppEnable = cfg.cpufreq.epp != null;
       maxEnable = cfg.cpufreq.max != null;
       minEnable = cfg.cpufreq.min != null;
+      pstateActive = any (p: elem p config.boot.kernelParams) [
+        "amd_pstate=active"
+        "intel_pstate=active"
+      ];
       enable = !config.boot.isContainer && (governorEnable || maxEnable || minEnable);
     in
     mkIf enable {
+      assertions = [
+        {
+          assertion = !eppEnable || (cfg.cpuFreqGovernor == "powersave" && pstateActive);
+          message = ''
+            cpufreq.epp can only be used with the \"powersave\" governor and with either
+            amd_pstate or intel_pstate in active mode.
+          '';
+        }
+      ];
 
       boot.kernelModules = optional governorEnable "cpufreq_${cfg.cpuFreqGovernor}";
 
@@ -83,11 +105,15 @@ in
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = "yes";
-          ExecStart =
-            "${cpupower}/bin/cpupower frequency-set "
-            + optionalString governorEnable "--governor ${cfg.cpuFreqGovernor} "
-            + optionalString maxEnable "--max ${toString cfg.cpufreq.max} "
-            + optionalString minEnable "--min ${toString cfg.cpufreq.min} ";
+          ExecStart = [
+            (
+              "${cpupower}/bin/cpupower frequency-set "
+              + optionalString governorEnable "--governor ${cfg.cpuFreqGovernor} "
+              + optionalString maxEnable "--max ${toString cfg.cpufreq.max} "
+              + optionalString minEnable "--min ${toString cfg.cpufreq.min} "
+            )
+          ]
+          ++ lib.optional eppEnable "${cpupower}/bin/cpupower set -e ${cfg.cpufreq.epp}";
           SuccessExitStatus = "0 237";
         };
       };
