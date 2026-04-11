From: "Serg" <g00g1.github@at.encryp.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rspamd: Add localsLua option to rspamd module
Date: Sat, 11 Apr 2026 17:48:55 +0000
Message-ID: <509039.patch.46b569d0f014@nixpkgs.nixlore.dev>
In-Reply-To: <509039@nixpkgs.nixlore.dev>
References: <509039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509039/commits/46b569d0f014eef41600ae9bc73c183c4680b15a
X-GitHub-Login: g00g1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add localsLua option to pass multiple Lua rule files to rspamd.
---
 nixos/modules/services/mail/rspamd.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 189d2c078e0d..e6199865d74d 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -241,6 +241,10 @@ let
       name = "rspamd.local.lua";
       path = cfg.localLuaRules;
     })
+    ++ (mapAttrsToList (name: file: {
+      name = "lua.local.d/${name}";
+      path = file.source;
+    }) (filterFiles cfg.localsLua))
     ++ [
       {
         name = "rspamd.conf";
@@ -346,6 +350,14 @@ in
         '';
       };
 
+      localsLua = mkOption {
+        type = with types; attrsOf (submodule (configFileModule "localsLua"));
+        default = { };
+        description = ''
+          Local Lua files, written into {file}`/etc/rspamd/lua.local.d/{name}`.
+        '';
+      };
+
       workers = mkOption {
         type = with types; attrsOf (submodule workerOpts);
         description = ''
