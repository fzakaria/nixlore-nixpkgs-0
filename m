From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autobrr: fix incorrect arguments passed to dasel
Date: Thu, 19 Mar 2026 12:10:16 +0000
Message-ID: <501292.patch.68b3baf8427d@nixpkgs.nixlore.dev>
In-Reply-To: <501292@nixpkgs.nixlore.dev>
References: <501292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501292/commits/68b3baf8427d95f96bb1e22ddcaafb3eac6e310c
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/autobrr.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
index 9ea4cef85ac5..e7dbe2d1853f 100644
--- a/nixos/modules/services/misc/autobrr.nix
+++ b/nixos/modules/services/misc/autobrr.nix
@@ -8,8 +8,10 @@
 let
   cfg = config.services.autobrr;
   configFormat = pkgs.formats.toml { };
-  configTemplate = configFormat.generate "autobrr.toml" cfg.settings;
-  templaterCmd = ''${lib.getExe pkgs.dasel} put -f '${configTemplate}' -v "$(${config.systemd.package}/bin/systemd-creds cat sessionSecret)" -o %S/autobrr/config.toml "sessionSecret"'';
+  configTemplate = configFormat.generate "autobrr.toml" (cfg.settings // { sessionSecret = ""; });
+  preStartScript = pkgs.writeShellScript "create-autobrr-config" ''
+    ${lib.getExe pkgs.dasel} -i toml -o toml --root "sessionSecret = '$(${config.systemd.package}/bin/systemd-creds cat sessionSecret)'" < ${configTemplate} > $1/autobrr/config.toml
+  '';
 in
 {
   options = {
@@ -75,7 +77,7 @@ in
         DynamicUser = true;
         LoadCredential = "sessionSecret:${cfg.secretFile}";
         StateDirectory = "autobrr";
-        ExecStartPre = "${lib.getExe pkgs.bash} -c '${templaterCmd}'";
+        ExecStartPre = "${preStartScript} %S";
         ExecStart = "${lib.getExe cfg.package} --config %S/autobrr";
         Restart = "on-failure";
       };
