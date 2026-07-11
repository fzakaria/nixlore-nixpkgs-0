From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sing-box: support immutable /etc
Date: Sat, 11 Jul 2026 15:27:02 +0000
Message-ID: <540786.patch.e2d5ca966a89@nixpkgs.nixlore.dev>
In-Reply-To: <540786@nixpkgs.nixlore.dev>
References: <540786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540786/commits/e2d5ca966a89c1cbf0cfd2e63b71b86b9ce85e37
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid setting ConfigurationDirectory when /etc is provided by an immutable overlay. Use the explicit /etc/sing-box path so the service does not depend on CONFIGURATION_DIRECTORY being set.
---
 nixos/modules/services/networking/sing-box.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
index 3076d94e83b9..0808d7b2df2e 100644
--- a/nixos/modules/services/networking/sing-box.nix
+++ b/nixos/modules/services/networking/sing-box.nix
@@ -7,6 +7,7 @@
 }:
 let
   cfg = config.services.sing-box;
+  immutableEtc = config.system.etc.overlay.enable && !config.system.etc.overlay.mutable;
   settingsFormat = pkgs.formats.json { };
 in
 {
@@ -50,7 +51,7 @@ in
       serviceConfig = {
         User = "sing-box";
         Group = "sing-box";
-        ConfigurationDirectory = "sing-box";
+        ConfigurationDirectory = lib.mkIf (!immutableEtc) "sing-box";
         StateDirectory = "sing-box";
         StateDirectoryMode = "0700";
         RuntimeDirectory = "sing-box";
@@ -66,11 +67,11 @@ in
           lib.mkIf (cfg.settings != { }) "+${script}";
         ExecStart =
           let
-            configDir = if cfg.settings != { } then "RUNTIME_DIRECTORY" else "CONFIGURATION_DIRECTORY";
+            configDir = if cfg.settings != { } then "\${RUNTIME_DIRECTORY}" else "/etc/sing-box";
           in
           [
             ""
-            "${lib.getExe cfg.package} -D \${STATE_DIRECTORY} -C \${${configDir}} run"
+            "${lib.getExe cfg.package} -D \${STATE_DIRECTORY} -C ${configDir} run"
           ];
       };
       # After= is specified by upstream
