From: "Sean Collins" <seancollins2027@u.northwestern.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: add hub.updateOnStart for hermetic deploys
Date: Wed, 11 Nov 2026 22:37:37 +0000
Message-ID: <586947.patch.3526dd45df2d@nixpkgs.nixlore.dev>
In-Reply-To: <586947@nixpkgs.nixlore.dev>
References: <586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586947/commits/3526dd45df2d2cfd7e74c948e6f084b126273a68
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup script runs `cscli hub update` unconditionally before the
service starts. On hosts without hub access the update fails, the
setup script aborts, and crowdsec never starts (NixOS/nixpkgs#520206).

Add `services.crowdsec.hub.updateOnStart` (default true, preserving
current behaviour) so operators of hermetic or air-gapped deployments
can skip the start-time update. The daily autoUpdateService timer is
unchanged.
---
 .../services/security/crowdsec/default.nix     | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
index 7e531940ef2f..3e50b3790493 100644
--- a/nixos/modules/services/security/crowdsec/default.nix
+++ b/nixos/modules/services/security/crowdsec/default.nix
@@ -114,6 +114,18 @@ in
       '';
       type = lib.types.submodule {
         options = {
+          updateOnStart = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = ''
+              Whether to run `cscli hub update` in the setup step before the
+              service starts. Set to `false` for hermetic or air-gapped
+              deployments where the hub is unreachable: an unconditional
+              update there fails the setup script and the service never
+              starts. The daily `autoUpdateService` timer is unaffected.
+            '';
+          };
+
           collections = lib.mkOption {
             type = lib.types.listOf lib.types.str;
             default = [ ];
@@ -721,9 +733,11 @@ in
               ) "cscli ${lib.toLower x} install ${argString cfg.hub.${x}}";
           in
           ''
-            echo "Updating hub..."
+            ${lib.optionalString cfg.hub.updateOnStart ''
+              echo "Updating hub..."
 
-            cscli hub update
+              cscli hub update
+            ''}
 
             echo "Installing resources..."
 
