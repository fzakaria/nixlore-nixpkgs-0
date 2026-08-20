From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/upki: symlink upki config file in etc
Date: Thu, 20 Aug 2026 17:25:45 +0000
Message-ID: <554750.patch.9ac66ddaca11@nixpkgs.nixlore.dev>
In-Reply-To: <554750@nixpkgs.nixlore.dev>
References: <554750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554750/commits/9ac66ddaca11b720ddf49aa95995d4b822c6992b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Providing a symlink from /etc/upki/config.toml to the nix-generated
configuration file ensures that unprivileged users running upki can
properly discover the system configuration.
---
 nixos/modules/programs/upki.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
index abbb26332ef0..9cad4913dffa 100644
--- a/nixos/modules/programs/upki.nix
+++ b/nixos/modules/programs/upki.nix
@@ -38,6 +38,8 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
+    environment.etc."upki/config.toml".source = configFile;
+
     services.upki.settings = {
       cache-dir = lib.mkDefault "/var/cache/upki";
       revocation.fetch-url = lib.mkDefault "https://upki.rustls.dev/";
@@ -54,11 +56,14 @@ in
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
 
+      restartTriggers = [ config.environment.etc."upki/config.toml".source ];
+
       serviceConfig = {
         Type = "oneshot";
-        ExecStart = "${lib.getExe cfg.package} --config-file ${configFile} fetch";
+        ExecStart = "${lib.getExe cfg.package} --config-file /etc/upki/config.toml fetch";
         User = "upki";
         Group = "upki";
+        ConfigurationDirectory = "upki";
         CacheDirectory = "upki";
         CacheDirectoryMode = "0755";
         UMask = "0022";
@@ -94,4 +99,8 @@ in
       };
     };
   };
+
+  meta = {
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
 }
