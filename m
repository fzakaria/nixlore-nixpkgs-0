From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/suricata: add enabledRules option
Date: Sat, 19 Sep 2026 08:19:15 +0000
Message-ID: <564826.patch.81072e3d1039@nixpkgs.nixlore.dev>
In-Reply-To: <564826@nixpkgs.nixlore.dev>
References: <564826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564826/commits/81072e3d1039bcaa4543f5d1f87d9ba01e1694d8
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/suricata/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 39e9ffcd9fff..46ee02a93da6 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -154,6 +154,15 @@ in
       '';
     };
 
+    enabledRules = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        List of rules that should be re-enabled despite being disabled via
+        {option}`services.suricata.disabledRules`.
+      '';
+    };
+
     dropRules = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -261,6 +270,7 @@ in
               ${python.interpreter} ${pkg}/bin/suricata-update update-sources
               ${python.interpreter} ${pkg}/bin/suricata-update update --suricata-conf ${cfg.configFile} --no-test \
                 --disable-conf ${pkgs.writeText "suricata-disable-conf" "${concatStringsSep "\n" cfg.disabledRules}"} \
+                --enable-conf ${pkgs.writeText "suricata-enable-conf" "${concatStringsSep "\n" cfg.enabledRules}"} \
                 --drop-conf ${pkgs.writeText "suricata-drop.conf" "${concatStringsSep "\n" cfg.dropRules}"}
             '';
           serviceConfig = {
