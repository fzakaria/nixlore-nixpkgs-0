From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/xray: pick settingsFile format by extension
Date: Sat, 31 Oct 2026 09:13:03 +0000
Message-ID: <581315.patch.f89b97615106@nixpkgs.nixlore.dev>
In-Reply-To: <581315@nixpkgs.nixlore.dev>
References: <581315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581315/commits/f89b97615106c8428ecd3c0de394663c4e23da45
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 8b55b24b008e..840e99e59eb4 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -26,10 +26,15 @@ with lib;
       settingsFile = mkOption {
         type = types.nullOr types.path;
         default = null;
-        example = "/etc/xray/config.json";
+        example = "/etc/xray/config.yaml";
         description = ''
           The absolute path to the configuration file.
 
+          xray selects the parser from the file extension, so files ending in
+          `.yaml`, `.yml` or `.toml` are read as YAML or TOML, and anything
+          else is read as JSON. When the file comes from a secret manager, make
+          sure the secret's path keeps the extension.
+
           Either `settingsFile` or `settings` must be specified.
 
           See <https://www.v2fly.org/en_US/config/overview.html>.
@@ -80,6 +85,16 @@ with lib;
             '';
           };
 
+      settingsExtension =
+        if cfg.settingsFile == null then
+          "json"
+        else
+          findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile)) "json" [
+            "yaml"
+            "yml"
+            "toml"
+          ];
+
     in
     mkIf cfg.enable {
       assertions = [
@@ -94,9 +109,9 @@ with lib;
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
-          ExecStart = "${cfg.package}/bin/xray -config \"\${CREDENTIALS_DIRECTORY}\"/config.json";
+          ExecStart = "${cfg.package}/bin/xray -config \"\${CREDENTIALS_DIRECTORY}\"/config.${settingsExtension}";
           DynamicUser = true;
-          LoadCredential = "config.json:${settingsFile}";
+          LoadCredential = "config.${settingsExtension}:${settingsFile}";
           CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           NoNewPrivileges = true;
