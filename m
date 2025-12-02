From: "Erin of Yukis" <erin-dev@ninetailed.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/boinc: Add option to enable Podman based workload support
Date: Tue, 02 Dec 2025 22:09:25 +0000
Message-ID: <467289.patch.73cb8aebb5e1@nixpkgs.nixlore.dev>
In-Reply-To: <467289@nixpkgs.nixlore.dev>
References: <467289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467289/commits/73cb8aebb5e184f7b473a196b0048b301a9f1bfd
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/computing/boinc/client.nix       | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
index 271ce689655a..04b7c36f5da3 100644
--- a/nixos/modules/services/computing/boinc/client.nix
+++ b/nixos/modules/services/computing/boinc/client.nix
@@ -10,7 +10,8 @@ let
 
   fhsEnv = pkgs.buildFHSEnv {
     name = "boinc-fhs-env";
-    targetPkgs = pkgs': [ cfg.package ] ++ cfg.extraEnvPackages;
+    targetPkgs =
+      pkgs': [ cfg.package ] ++ cfg.extraEnvPackages ++ lib.optional cfg.enablePodman pkgs.podman;
     runScript = "/bin/boinc_client";
   };
   fhsEnvExecutable = "${fhsEnv}/bin/${fhsEnv.name}";
@@ -41,6 +42,20 @@ in
       '';
     };
 
+    enablePodman = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Whether to enable support for running Podman based workloads.
+
+        BOINC recommends to always enable Docker/Podman in deployments to make
+        it easier for BOINC projects to develop new cross-platform workloads.
+
+        See also: <https://github.com/BOINC/boinc/wiki/Installing-Docker>
+      '';
+    };
+
     allowRemoteGuiRpc = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -102,9 +117,14 @@ in
       description = "BOINC Client";
       home = cfg.dataDir;
       isSystemUser = true;
+      autoSubUidGidRange = cfg.enablePodman;
     };
     users.groups.boinc = { };
 
+    virtualisation = lib.mkIf cfg.enablePodman {
+      podman.enable = true;
+    };
+
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' - boinc boinc - -"
     ];
