From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/regreet: set greeter user home to a writable state dir
Date: Sat, 13 Jun 2026 02:22:44 +0000
Message-ID: <531211.patch.8a0717bb0664@nixpkgs.nixlore.dev>
In-Reply-To: <531211@nixpkgs.nixlore.dev>
References: <531211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531211/commits/8a0717bb0664e86b7f306ed8e0236b4bb0f37ae9
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK attempts to create `$HOME/.cache` for its pipeline shader cache when ReGreet starts. The default greeter user home is `/var/empty`, which is immutable on NixOS, so this produces cache-directory creation warnings. Default the built-in greeter user's home to ReGreet's writable state directory while preserving explicit user overrides and only warning for custom users that still use `/var/empty`.
---
 .../services/display-managers/regreet.nix     | 50 ++++++++++++-------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
index 4558003c917a..18bd2e7ba479 100644
--- a/nixos/modules/services/display-managers/regreet.nix
+++ b/nixos/modules/services/display-managers/regreet.nix
@@ -7,7 +7,13 @@
 let
   cfg = config.services.displayManager.regreet;
   settingsFormat = pkgs.formats.toml { };
-  user = config.services.greetd.settings.default_session.user;
+  userName = config.services.greetd.settings.default_session.user;
+  user = config.users.users.${userName} or { };
+  dataDir =
+    if lib.versionAtLeast (cfg.package.version) "0.2.0" then
+      "/var/lib/regreet"
+    else
+      "/var/cache/regreet";
 in
 {
   imports = [
@@ -147,6 +153,26 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = user != { };
+        message = "regreet: user ${userName} does not exist. Please create it before referencing it.";
+      }
+    ];
+
+    warnings = lib.optional ((user ? home) && (user.home == "/var/empty")) ''
+      regreet: the home directory for user ${userName} is set to `/var/empty`, which is immutable.
+      Consider setting
+      ```
+        users.users.${userName}.home = ${dataDir};
+      ```
+      or setting the default again:
+      ```
+        services.greetd.settings.default_session.user = "greeter";
+      ```
+      The directory is created by this module automatically.
+    '';
+
     environment.systemPackages = lib.optional (cfg.theme.package != null) cfg.theme.package ++ [
       cfg.iconTheme.package
       cfg.cursorTheme.package
@@ -186,27 +212,17 @@ in
     systemd.tmpfiles.settings."10-regreet" =
       let
         defaultConfig = {
-          inherit user;
-          group =
-            if config.users.users.${user}.group != "" then config.users.users.${user}.group else "greeter";
+          user = userName;
+          group = if ((user.group or "") != "") then user.group else "greeter";
           mode = "0755";
         };
-        dataDir =
-          if lib.versionAtLeast (cfg.package.version) "0.2.0" then
-            { "/var/lib/regreet".d = defaultConfig; }
-          else
-            { "/var/cache/regreet".d = defaultConfig; };
       in
       {
         "/var/log/regreet".d = defaultConfig;
-      }
-      // dataDir;
+        ${dataDir}.d = defaultConfig;
+      };
 
-    assertions = [
-      {
-        assertion = (config.users.users.${user} or { }) != { };
-        message = "regreet: user ${user} does not exist. Please create it before referencing it.";
-      }
-    ];
+    # Provide a writeable `$HOME/.cache` for GTK pipeline shader cache
+    users.users = lib.mkIf (userName == "greeter") { greeter.home = lib.mkDefault dataDir; };
   };
 }
