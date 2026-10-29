From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: fix native module directory validation
Date: Thu, 29 Oct 2026 19:41:42 +0000
Message-ID: <580650.patch.dde65bd72899@nixpkgs.nixlore.dev>
In-Reply-To: <580650@nixpkgs.nixlore.dev>
References: <580650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580650/commits/dde65bd72899c015696032345a4221ab635ff41e
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #580512
---
 pkgs/by-name/di/discord/darwin.nix            |  8 +++++--
 .../di/discord/disable-breaking-updates.py    |  5 ++--
 pkgs/by-name/di/discord/linux.nix             |  9 +++++---
 pkgs/by-name/di/discord/package.nix           | 23 ++++++++++---------
 4 files changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/di/discord/darwin.nix b/pkgs/by-name/di/discord/darwin.nix
index 59eec51f185d..4bc2563984b0 100644
--- a/pkgs/by-name/di/discord/darwin.nix
+++ b/pkgs/by-name/di/discord/darwin.nix
@@ -7,6 +7,7 @@
   desktopName,
   passthru,
   moduleSrcs,
+  moduleManifest,
   # Package utilities
   disableBreakingUpdates,
   stageModules,
@@ -16,8 +17,8 @@
   withEquicord ? false,
   withMoonlight ? false,
   # Disabling this would normally break Discord.
-  # The intended use-case for this is when SKIP_HOST_UPDATE is enabled via other means,
-  # for example if a settings.json is linked declaratively (e.g., with home-manager).
+  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
+  # enabled via other means, such as a declaratively linked settings.json
   disableUpdates ? true,
   # Package arguments
   commandLineArgs ? "",
@@ -106,6 +107,9 @@ stdenv.mkDerivation (finalAttrs: {
         extractDistro ${src} "$out/share/${pname}/modules/${name}"
       '') moduleSrcs
     )}
+    # The updater creates pending even when module updates are disabled
+    mkdir -p "$out/share/${pname}/modules/pending"
+    echo ${lib.escapeShellArg moduleManifest} > "$out/share/${pname}/modules/installed.json"
 
     # wrap executable to $out/bin
     mkdir -p $out/bin
diff --git a/pkgs/by-name/di/discord/disable-breaking-updates.py b/pkgs/by-name/di/discord/disable-breaking-updates.py
index dba9a493e912..3e306be4731a 100644
--- a/pkgs/by-name/di/discord/disable-breaking-updates.py
+++ b/pkgs/by-name/di/discord/disable-breaking-updates.py
@@ -44,9 +44,8 @@ if os.path.exists(settings_path):
 else:
     settings = {}
 
-required_settings = {"SKIP_HOST_UPDATE": True}
-if "@skipModuleUpdate@" == "true":
-    required_settings["SKIP_MODULE_UPDATE"] = True
+# The module directory is pinned in the Nix store and cannot accept updates
+required_settings = {"SKIP_HOST_UPDATE": True, "SKIP_MODULE_UPDATE": True}
 
 missing_settings = {
     key: value for key, value in required_settings.items() if settings.get(key) != value
diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index 4a57cf4f4d96..d553dbf275fb 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -7,6 +7,7 @@
   desktopName,
   passthru,
   moduleSrcs,
+  moduleManifest,
   # Package utilities
   disableBreakingUpdates,
   stageModules,
@@ -16,8 +17,8 @@
   withEquicord ? false,
   withMoonlight ? false,
   # Disabling this would normally break Discord.
-  # The intended use-case for this is when SKIP_HOST_UPDATE is enabled via other means,
-  # for example if a settings.json is linked declaratively (e.g., with home-manager).
+  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
+  # enabled via other means, such as a declaratively linked settings.json
   disableUpdates ? true,
   # Feature flags (Linux exclusive)
   withTTS ? true,
@@ -222,8 +223,10 @@ stdenv.mkDerivation (finalAttrs: {
         brotli -d < ${src} | tar xf - --strip-components=1 -C $out/opt/${binaryName}/modules/${name}
       '') moduleSrcs
     )}
+    echo ${lib.escapeShellArg moduleManifest} > $out/opt/${binaryName}/modules/installed.json
 
-    mkdir -p $out/opt/${binaryName}/modules/discord_krisp/KMS/logs
+    # The updater creates pending even when module updates are disabled
+    mkdir -p $out/opt/${binaryName}/modules/{pending,discord_krisp/KMS/logs}
 
     # Chromium 148 multiplies Plasma's GTK DPI scale by the native Wayland surface
     # scale, which makes the UI too large. See #551645
diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
index d30cc73d6885..c283b7ca8057 100644
--- a/pkgs/by-name/di/discord/package.nix
+++ b/pkgs/by-name/di/discord/package.nix
@@ -8,8 +8,8 @@
   withEquicord ? false,
   withMoonlight ? false,
   # Disabling this would normally break Discord.
-  # The intended use-case for this is when SKIP_HOST_UPDATE is enabled via other means,
-  # for example if a settings.json is linked declaratively (e.g., with home-manager).
+  # The intended use-case is when SKIP_HOST_UPDATE and SKIP_MODULE_UPDATE are
+  # enabled via other means, such as a declaratively linked settings.json
   disableUpdates ? true,
   # Feature flags (Linux exclusive)
   withTTS ? true,
@@ -74,6 +74,10 @@ let
 
   moduleVersions = lib.mapAttrs (_: mod: mod.version) source.modules;
 
+  moduleManifest = builtins.toJSON (
+    lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions
+  );
+
   configDir =
     if isLinux then
       "\${DISCORD_USER_DATA_DIR-\${XDG_CONFIG_HOME:-$HOME/.config}}/${lib.toLower binaryName}"
@@ -83,18 +87,15 @@ let
       in
       "\${DISCORD_USER_DATA_DIR-$HOME/Library/Application Support}/${configDirName}";
 
-  # Symlink native modules from the nix store into the user config dir
-  # where Discord's JS moduleUpdater expects them.
+  # Link the whole directory so Discord's native module boundary check sees
+  # the same real path for the module root and the modules it contains
+  # See https://github.com/NixOS/nixpkgs/issues/580512
   stageModules = writeShellScript "discord-stage-modules" ''
     store_modules="$1"
     modules_dir="${configDir}/${version}/modules"
     rm -rf "$modules_dir"
-    mkdir -p "$modules_dir"
-    for m in ${lib.concatStringsSep " " (lib.attrNames moduleSrcs)}; do
-      ln -sn "$store_modules/$m" "$modules_dir/$m"
-    done
-    echo '${builtins.toJSON (lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions)}' \
-      > "$modules_dir/installed.json"
+    mkdir -p "$(dirname "$modules_dir")"
+    ln -s "$store_modules" "$modules_dir"
   '';
 
   disableBreakingUpdates =
@@ -102,7 +103,6 @@ let
       {
         pythonInterpreter = python3.interpreter;
         configDirName = lib.toLower binaryName;
-        skipModuleUpdate = lib.boolToString withOpenASAR;
         meta.mainProgram = "disable-breaking-updates.py";
       }
       ''
@@ -135,6 +135,7 @@ let
             disableBreakingUpdates
             stageModules
             moduleSrcs
+            moduleManifest
             ;
         }
       );
