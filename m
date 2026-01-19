From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] nixos/hedgedoc: replace systemd `preStart` with `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:18 +0000
Message-ID: <481640.patch.952628297a35@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/952628297a3585afc64299b96068b09cb0bee3d0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/hedgedoc.nix | 22 +++++++++-----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 646eb1f79d09..504cc3a6e253 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -291,23 +291,21 @@ in
       documentation = [ "https://docs.hedgedoc.org/" ];
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      preStart =
-        let
-          configFile = settingsFormat.generate "hedgedoc-config.json" {
-            production = cfg.settings;
-          };
-        in
-        ''
-          ${pkgs.envsubst}/bin/envsubst \
-            -o /run/${name}/config.json \
-            -i ${configFile}
-          ${pkgs.coreutils}/bin/mkdir -p ${cfg.settings.uploadsPath}
-        '';
       serviceConfig = {
         User = name;
         Group = name;
 
         Restart = "always";
+        ExecStartPre =
+          let
+            configFile = settingsFormat.generate "hedgedoc-config.json" {
+              production = cfg.settings;
+            };
+          in
+          [
+            "${pkgs.envsubst}/bin/envsubst -o /run/${name}/config.json -i ${configFile}"
+            "${pkgs.coreutils}/bin/mkdir -p ${cfg.settings.uploadsPath}"
+          ];
         ExecStart = lib.getExe cfg.package;
         RuntimeDirectory = [ name ];
         StateDirectory = [ name ];
