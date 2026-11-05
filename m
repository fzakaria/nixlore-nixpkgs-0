From: "fdeitylink" <11952260+fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discord: unpack modules to new layout on darwin
Date: Thu, 05 Nov 2026 01:00:46 +0000
Message-ID: <583412.patch.aa5c6b3830fd@nixpkgs.nixlore.dev>
In-Reply-To: <583412@nixpkgs.nixlore.dev>
References: <583412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583412/commits/aa5c6b3830fdd34ffc41715ddd21fd9cab3ef556
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, Discord uses the new native updater, which expects modules to
be unpacked to `app-<host version>/modules/<name>-<module
version>/<name>` instead of the old `<host version>/modules/<name>`

It also stores delta manifests from each installed host and module's
brotli tar into a per-config installer.db file. Update the module
unpacking step and stageModules to write the delta manifests into the
database
---
 pkgs/by-name/di/discord/darwin.nix   | 47 ++++++++++++++++++------
 pkgs/by-name/di/discord/linux.nix    | 18 +++++-----
 pkgs/by-name/di/discord/metadata.nix | 12 ++++++-
 pkgs/by-name/di/discord/package.nix  | 54 ++++++++++++++++++----------
 4 files changed, 93 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/di/discord/darwin.nix b/pkgs/by-name/di/discord/darwin.nix
index 4bc2563984b0..c124b0630412 100644
--- a/pkgs/by-name/di/discord/darwin.nix
+++ b/pkgs/by-name/di/discord/darwin.nix
@@ -5,9 +5,9 @@
   meta,
   binaryName,
   desktopName,
+  hostVersion,
   passthru,
   moduleSrcs,
-  moduleManifest,
   # Package utilities
   disableBreakingUpdates,
   stageModules,
@@ -27,6 +27,7 @@
   stdenv,
   makeWrapper,
   brotli,
+  jq,
   python3,
   writeScript,
   fetchurl,
@@ -72,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     brotli
+    jq
     makeWrapper
   ];
 
@@ -96,26 +98,51 @@ stdenv.mkDerivation (finalAttrs: {
       # Discord's distro tarballs store symlinks with mode 000, which makes
       # them unreadable on Darwin. Recreate them with normal permissions.
       ${fixDistroSymlinks} "$tarball" "$dest"
+
+      tar xfO "$tarball" delta_manifest.json
+
       rm "$tarball"
     }
 
-    extractDistro "$src" "$out/Applications"
+    host=$(mktemp)
+
+    extractDistro "$src" "$out/Applications" \
+      | jq '{ host_version: ${builtins.toJSON hostVersion}, distro_manifest: ., install_state: "Installed" }' \
+      > "$host"
+
+    modules=$(mktemp)
+
+    ${lib.concatMapAttrsStringSep "\n" (
+      name:
+      { src, version }:
+      let
+        module_version = {
+          inherit version;
+          module = {
+            inherit name;
+            host_version = hostVersion;
+          };
+        };
+      in
+      ''
+        mkdir -p "$out/share/${pname}/modules/${name}-${toString version}/${name}"
+        extractDistro ${src} "$out/share/${pname}/modules/${name}-${toString version}/${name}" \
+          | jq '{ module_version: ${builtins.toJSON module_version}, distro_manifest: ., install_state: "Installed" }' \
+          >> "$modules"
+      ''
+    ) moduleSrcs}
 
-    ${lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: src: ''
-        mkdir -p "$out/share/${pname}/modules/${name}"
-        extractDistro ${src} "$out/share/${pname}/modules/${name}"
-      '') moduleSrcs
-    )}
     # The updater creates pending even when module updates are disabled
     mkdir -p "$out/share/${pname}/modules/pending"
-    echo ${lib.escapeShellArg moduleManifest} > "$out/share/${pname}/modules/installed.json"
+
+    jq --slurpfile modules "$modules" '[. + { $modules }]' "$host" > "$out/share/${pname}/deltas.json"
+    rm "$host" "$modules"
 
     # wrap executable to $out/bin
     mkdir -p $out/bin
     makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
       ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
-      --run "${finalAttrs.stageModules} \"$out/share/${pname}/modules\"" \
+      --run "${finalAttrs.stageModules} \"$out/share/${pname}/modules\" \"$out/share/${pname}/deltas.json\"" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
     runHook postInstall
diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index d553dbf275fb..55967add2ed0 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -7,7 +7,6 @@
   desktopName,
   passthru,
   moduleSrcs,
-  moduleManifest,
   # Package utilities
   disableBreakingUpdates,
   stageModules,
@@ -217,13 +216,16 @@ stdenv.mkDerivation (finalAttrs: {
     # The module directory layout must match what Discord's node runtime
     # expects: modules/<name>/ (the moduleUpdater extracts zips into
     # path.join(moduleInstallPath, moduleName) see processUnzipQueue)
-    ${lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: src: ''
-        mkdir -p $out/opt/${binaryName}/modules/${name}
-        brotli -d < ${src} | tar xf - --strip-components=1 -C $out/opt/${binaryName}/modules/${name}
-      '') moduleSrcs
-    )}
-    echo ${lib.escapeShellArg moduleManifest} > $out/opt/${binaryName}/modules/installed.json
+    ${lib.concatMapAttrsStringSep "\n" (name: mod: ''
+      mkdir -p $out/opt/${binaryName}/modules/${name}
+      brotli -d < ${mod.src} | tar xf - --strip-components=1 -C $out/opt/${binaryName}/modules/${name}
+    '') moduleSrcs}
+
+    echo ${
+      lib.escapeShellArg (
+        builtins.toJSON (lib.mapAttrs (_: mod: { installedVersion = mod.version; }) moduleSrcs)
+      )
+    } > $out/opt/${binaryName}/modules/installed.json
 
     # The updater creates pending even when module updates are disabled
     mkdir -p $out/opt/${binaryName}/modules/{pending,discord_krisp/KMS/logs}
diff --git a/pkgs/by-name/di/discord/metadata.nix b/pkgs/by-name/di/discord/metadata.nix
index 193774b55506..bc042255ceca 100644
--- a/pkgs/by-name/di/discord/metadata.nix
+++ b/pkgs/by-name/di/discord/metadata.nix
@@ -93,10 +93,20 @@ lib.genAttrs [ "discord" "discord-ptb" "discord-canary" "discord-development" ]
     args = (variants.${stdenv.hostPlatform.system} or variants.default).${pname};
     platformName = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
     source = sources."${platformName}-${args.branch}";
+
+    hostVersion = {
+      host = {
+        name = "app";
+        release_channel = args.branch;
+        platform = platformName;
+        arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
+      };
+      version = map lib.toInt (lib.splitString "." source.version);
+    };
   in
   args
   // {
-    inherit source;
+    inherit source hostVersion;
     meta = meta // {
       mainProgram = args.binaryName;
     };
diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
index c283b7ca8057..b1456b9d5cdc 100644
--- a/pkgs/by-name/di/discord/package.nix
+++ b/pkgs/by-name/di/discord/package.nix
@@ -31,6 +31,7 @@
   callPackage,
   fetchurl,
   python3,
+  sqlite,
   # Discord mods
   openasar,
   vencord,
@@ -39,13 +40,14 @@
 }@args:
 
 let
-  inherit (stdenv.hostPlatform) isLinux;
+  inherit (stdenv.hostPlatform) isLinux isDarwin;
 
   metadata = (callPackage ./metadata.nix { }).${pname};
   inherit (metadata)
     meta
     binaryName
     desktopName
+    hostVersion
     self
     branch
     ;
@@ -59,6 +61,7 @@ let
     "runCommand"
     "callPackage"
     "python3"
+    "sqlite"
   ];
 
   discordMods = [
@@ -70,14 +73,13 @@ let
 
   inherit (source) version;
 
-  moduleSrcs = lib.mapAttrs (_: mod: fetchurl { inherit (mod) url hash; }) source.modules;
+  moduleSrcs = lib.mapAttrs (_: mod: {
+    inherit (mod) version;
+    src = fetchurl { inherit (mod) url hash; };
+  }) source.modules;
 
   moduleVersions = lib.mapAttrs (_: mod: mod.version) source.modules;
 
-  moduleManifest = builtins.toJSON (
-    lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions
-  );
-
   configDir =
     if isLinux then
       "\${DISCORD_USER_DATA_DIR-\${XDG_CONFIG_HOME:-$HOME/.config}}/${lib.toLower binaryName}"
@@ -90,13 +92,25 @@ let
   # Link the whole directory so Discord's native module boundary check sees
   # the same real path for the module root and the modules it contains
   # See https://github.com/NixOS/nixpkgs/issues/580512
-  stageModules = writeShellScript "discord-stage-modules" ''
-    store_modules="$1"
-    modules_dir="${configDir}/${version}/modules"
-    rm -rf "$modules_dir"
-    mkdir -p "$(dirname "$modules_dir")"
-    ln -s "$store_modules" "$modules_dir"
-  '';
+  stageModules = writeShellScript "discord-stage-modules" (
+    ''
+      store_modules="$1"
+      modules_dir="${configDir}/${lib.optionalString isDarwin "app-" + version}/modules"
+      rm -rf "$modules_dir"
+      mkdir -p "$(dirname "$modules_dir")"
+      ln -s "$store_modules" "$modules_dir"
+    ''
+    + lib.optionalString isDarwin ''
+      deltas="$2"
+      ${lib.getExe sqlite} "${configDir}/installer.db" "
+        CREATE TABLE IF NOT EXISTS key_values (
+            key TEXT NOT NULL PRIMARY KEY,
+            value TEXT NOT NULL
+        );
+        REPLACE INTO key_values VALUES('host/app/${branch}/osx/arm64', CAST(readfile('$deltas') AS TEXT));
+      "
+    ''
+  );
 
   disableBreakingUpdates =
     runCommand "disable-breaking-updates.py"
@@ -112,16 +126,19 @@ let
         chmod +x $out/bin/disable-breaking-updates.py
       '';
 
-  # Remove arguments not supported by the Darwin package.
-  platformPkgArgs =
+  # Remove arguments not supported by the package.
+  platformPkgArgs = removeAttrs pkgArgs (
     if isLinux then
-      pkgArgs
+      [
+        "hostVersion"
+      ]
     else
-      removeAttrs pkgArgs [
+      [
         "withTTS"
         "enableAutoscroll"
         "useFHSEnv"
-      ];
+      ]
+  );
   finalUnwrapped =
     if unwrappedDiscord != null then
       unwrappedDiscord
@@ -135,7 +152,6 @@ let
             disableBreakingUpdates
             stageModules
             moduleSrcs
-            moduleManifest
             ;
         }
       );
