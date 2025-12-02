From: "Erin of Yukis" <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/boinc: Add `extraArgs` option to pass custom CLI args to BOINC client
Date: Tue, 02 Dec 2025 22:09:24 +0000
Message-ID: <467289.patch.b19adbaa9b3a@nixpkgs.nixlore.dev>
In-Reply-To: <467289@nixpkgs.nixlore.dev>
References: <467289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467289/commits/b19adbaa9b3a6fa81521d0ae2abd50a6d48046bf
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/computing/boinc/client.nix       | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
index 8467e4b297c1..271ce689655a 100644
--- a/nixos/modules/services/computing/boinc/client.nix
+++ b/nixos/modules/services/computing/boinc/client.nix
@@ -2,11 +2,11 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
   cfg = config.services.boinc;
-  allowRemoteGuiRpcFlag = lib.optionalString cfg.allowRemoteGuiRpc "--allow_remote_gui_rpc";
 
   fhsEnv = pkgs.buildFHSEnv {
     name = "boinc-fhs-env";
@@ -77,6 +77,20 @@ in
           {var}`pkgs.ocl-icd` is also needed in this case.
       '';
     };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--gui_rpc_port"
+        "31417"
+      ];
+      description = ''
+        Additional arguments to pass to BOINC client instance.
+
+        See also: <https://boinc.berkeley.edu/wiki/Client_configuration#Command-line_optionss>
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -99,11 +113,17 @@ in
       description = "BOINC Client";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      script = ''
-        exec ${fhsEnvExecutable} --dir ${cfg.dataDir} ${allowRemoteGuiRpcFlag}
-      '';
       serviceConfig = {
         User = "boinc";
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            fhsEnvExecutable
+            "--dir"
+            cfg.dataDir
+          ]
+          ++ lib.optional cfg.allowRemoteGuiRpc "--allow_remote_gui_rpc"
+          ++ cfg.extraArgs
+        );
         Nice = 10;
       };
     };
