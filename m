From: "Sean Collins" <seancollins2027@u.northwestern.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: add hub.updateOnStart for hermetic deploys (closes #520206)
Date: Tue, 19 May 2026 16:07:37 +0000
Message-ID: <521985.patch.dcd67120cb36@nixpkgs.nixlore.dev>
In-Reply-To: <521985@nixpkgs.nixlore.dev>
References: <521985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521985/commits/dcd67120cb36b4fd7a6c2b9018dc5f7899ff4dd2
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sean Collins <sean@sunlitmoon.online>
---
 nixos/modules/services/security/crowdsec.nix | 36 ++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 78d861604dad..5e59292ea194 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -335,6 +335,40 @@ in
     hub = lib.mkOption {
       type = lib.types.submodule {
         options = {
+          updateOnStart = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = ''
+              Whether to run `cscli hub update` as part of the
+              `ExecStartPre` of `crowdsec.service`.
+
+              When `true` (the default, matching previous behaviour),
+              the service refreshes the hub data on every start.
+              This requires network connectivity to
+              `hub.crowdsec.net` at service-start time; if the call
+              fails (DNS unavailable, egress denied, air-gapped
+              host), the `ExecStartPre` script aborts under
+              `set -euo pipefail` and the service fails to start.
+              Combined with the `DynamicUser` + `StateDirectory`
+              semantics of `crowdsec-firewall-bouncer-register`,
+              the failure cascades permanently — see the
+              referenced issue for the cascade.
+
+              Set to `false` for:
+
+              - `pkgs.testers.nixosTest` VMs (no network by default).
+              - Air-gapped or DNS-strict deployments.
+              - First-boot environments where the service starts
+                before `network-online.target` is reachable.
+
+              When `false`, the hub data on disk is used as-is at
+              startup. Periodic updates via
+              `services.crowdsec.autoUpdateService = true` continue
+              to function independently and are not affected by
+              this option.
+            '';
+          };
+
           collections = lib.mkOption {
             type = lib.types.listOf lib.types.str;
             default = [ ];
@@ -553,6 +587,8 @@ in
       scriptArray = [
         "set -euo pipefail"
         "${lib.getExe' pkgs.coreutils "mkdir"} -p '${hubDir}'"
+      ]
+      ++ lib.optionals cfg.hub.updateOnStart [
         "${lib.getExe cscli} hub update"
       ]
       ++ lib.optionals (cfg.hub.collections != [ ]) [
