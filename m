From: "Matt Leon" <ml@mattleon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matterjs-server: add configuration option for state directory
Date: Mon, 21 Sep 2026 00:30:48 +0000
Message-ID: <565383.patch.1f5ab223105d@nixpkgs.nixlore.dev>
In-Reply-To: <565383@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383/commits/1f5ab223105d8fa1c19213a7d008c6dca088d2d6
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables matter-server module users' existing config to be ported over to the new matterjs-server module.

Signed-off-by: Matt Leon <ml@mattleon.com>
---
 .../services/home-automation/matterjs-server.nix       | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
index 874572600712..fca867d387d8 100644
--- a/nixos/modules/services/home-automation/matterjs-server.nix
+++ b/nixos/modules/services/home-automation/matterjs-server.nix
@@ -35,6 +35,12 @@ in
       {option}`services.matterjs-server.extraArgs`
     '';
 
+    stateDirectoryName = lib.mkOption {
+      type = lib.types.str;
+      default = "matterjs-server";
+      description = "State directory for configuration data managed by systemd under the state directory root, such as /var/lib.";
+    };
+
     extraArgs = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
@@ -73,7 +79,7 @@ in
           ExecStart = lib.escapeShellArgs (
             [
               (lib.getExe cfg.package)
-              "--storage-path=%S/matterjs-server"
+              "--storage-path=%S/${cfg.stateDirectoryName}"
               "--listen-address=${cfg.listenAddress}"
               "--port=${toString cfg.port}"
               "--production-mode"
@@ -81,7 +87,7 @@ in
             ++ cfg.extraArgs
           );
 
-          StateDirectory = "matterjs-server";
+          StateDirectory = cfg.stateDirectoryName;
           StateDirectoryMode = "0700";
 
           DynamicUser = true;
