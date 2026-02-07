From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] balatro: add support for Google Play and Xbox PC editions
Date: Sat, 07 Feb 2026 06:31:56 +0000
Message-ID: <487860.patch.5122924f493a@nixpkgs.nixlore.dev>
In-Reply-To: <487860@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860/commits/5122924f493a0c9bc3354c86e34c1c97d4350788
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Different editions of Balatro have essentially the same Lua codebase,
delegating to a native bridge `love.platform` to handle cloud
functionality like profiles and achievements.  These bridges are not
part of the standard LÖVE SDK, and hence aren't provided
by`pkgs.love`.

`withBridgePatch` uses the local filesystem for loading/saving games,
and short-circuits the other bridge functions.  This enables the Google
Play and Xbox PC editions of the game to be played with the open source
LÖVE runtime.
---
 doc/release-notes/rl-2605.section.md      |   2 +
 pkgs/by-name/ba/balatro/bridge_detour.lua | 229 ++++++++++++++++++++++
 pkgs/by-name/ba/balatro/package.nix       |  76 +++++--
 3 files changed, 288 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/ba/balatro/bridge_detour.lua

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index b0d55f8f5022..cd78b670c342 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -148,6 +148,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `balatro` now supports the Google Play and Xbox PC versions of the game.  Pass the `apk` or `Assets.zip` as `balatro.override { src = "…" }`.
+
 - `uptime-kuma` has been updated to v2, which requires an automated migration that can take a few hours. **A backup is highly recommended.**
   If your SQLite database is corrupted, the migration might fail and require [manual intervention](https://github.com/louislam/uptime-kuma/issues/5281).
   See the [migration guide](https://github.com/louislam/uptime-kuma/wiki/Migration-From-v1-To-v2) for more information.
diff --git a/pkgs/by-name/ba/balatro/bridge_detour.lua b/pkgs/by-name/ba/balatro/bridge_detour.lua
new file mode 100644
index 000000000000..a60126b34a36
--- /dev/null
+++ b/pkgs/by-name/ba/balatro/bridge_detour.lua
@@ -0,0 +1,229 @@
+--[[
+The game Balatro is implemented in Lua, with the standard LÖVE SDK.  However,
+each store that it's sold on (Steam, Google Play, Xbox PC, etc.) has its own SDK
+to provide features like cloud saving and achievement unlocking.
+
+To allow the same platform-agnostic Lua codebase to be deployed in all these
+contexts, each one has a custom bridge - `love.platform`.  This allows the game
+to call `writeSaveFile` and trust that it will be handled appropriately for
+whatever platform the player has available.  Unfortunately, that bridge is not
+supplied by LÖVE, and is therefore missing from Nix's `pkgs.love`.
+
+This file implements the functions that would otherwise utilize that missing
+bridge.  It was created by finding all of the `love.platform` callsites in the
+Balatro codebase, putting them in this file, and asking Gemini to implement a
+Linux version.
+]]
+
+love.platform = love.platform or {}
+package.loaded["love.platform"] = love.platform
+
+local FileOperationStatus = {
+  SUCCESS = 0,
+  FETCH_ERROR = 1,
+  CLOUD_SAVE_ERROR = 2,
+  CONFLICT = 3,
+  OFFLINE = 4,
+  LOAD_ERROR = 5,
+  NOT_FOUND = 6
+}
+
+function love.platform.init(onInitSuccess, onInitFailure)
+  love.filesystem.setIdentity("balatro")
+
+  if onInitSuccess then
+    onInitSuccess(love.system.getOS(), love.platform.getLocalPlayerName())
+  end
+  return true
+end
+
+function love.platform.setOnPlatformStatusChangedCallback(callback)
+  if callback then
+    callback(false, "Cloud unavailable.")
+  end
+end
+
+function love.platform.earlyInit() end
+function love.platform.update(dt) end
+function love.platform.shutdown() end
+
+
+function love.platform.getPlatformId()
+  return love.system.getOS()
+end
+
+function love.platform.getLocalPlayerName()
+  return os.getenv("USER") or os.getenv("LOGNAME") or "Player"
+end
+
+function love.platform.getLocalPlayerAvatar()
+  return nil
+end
+
+function love.platform.isPremium()
+  return true
+end
+
+function love.platform.isArcade()
+  return false
+end
+
+function love.platform.isFirstTimePlaying()
+  return not love.platform.saveGameExists("1", "profile.jkr")
+end
+
+function love.platform.isOffline()
+  -- If the game ever uses this for more than showing the offline warning, we
+  -- should set this back to true
+  return false
+end
+
+function love.platform.getNotchPosition()
+  return nil
+end
+
+
+-- Different builds use different file APIs; therefore, we implement both the
+-- thin wrapper around the framework's filesystem module and the more complex
+-- signatures with individual save slots.
+love.platform.localGetInfo = love.filesystem.getInfo
+love.platform.localRead = love.filesystem.read
+love.platform.localWrite = love.filesystem.write
+love.platform.localRemove = love.filesystem.remove
+love.platform.localCreateDirectory = love.filesystem.createDirectory
+
+
+-- some versions store their settings files in `common/`
+function love.filesystem.getInfo(filename, ...)
+  local info = love.platform.localGetInfo(filename, ...)
+
+  if not info then
+    info = love.platform.localGetInfo("common/" .. filename, ...)
+  end
+
+  return info
+end
+
+function love.filesystem.read(filename, ...)
+  local content, size = love.platform.localRead(filename, ...)
+
+  if not content then
+    content, size = love.platform.localRead("common/" .. filename, ...)
+  end
+
+  return content, size
+end
+
+
+function love.platform.writeSaveGame(profile, filename, data)
+  local parent = tostring(profile)
+
+  if not love.platform.localGetInfo(parent) then
+    love.platform.localCreateDirectory(parent)
+  end
+
+  return love.platform.localWrite(parent .. "/" .. filename, data)
+end
+
+function love.platform.loadSaveGame(profile, filename)
+  local parent = tostring(profile)
+  return love.platform.localRead(parent .. "/" .. filename)
+end
+
+function love.platform.saveGameExists(profile, filename)
+  local parent = tostring(profile)
+  return love.platform.localGetInfo(parent .. "/" .. filename) ~= nil
+end
+
+function love.platform.deleteSaveGameFile(profile, filename)
+  local parent = tostring(profile)
+  return love.platform.localRemove(parent .. "/" .. filename)
+end
+
+function love.platform.deleteSaveGame(profile)
+  local parent = tostring(profile)
+  return love.platform.localRemove(parent)
+end
+
+local load_game_callback
+local save_game_callback
+
+function love.platform.setLoadGameCallback(callback)
+  load_game_callback = callback
+end
+
+function love.platform.loadGameFile(filename)
+  local content, size = love.filesystem.read(filename)
+
+  if load_game_callback then
+    if content then
+      load_game_callback(filename, FileOperationStatus.SUCCESS, "", content, nil, nil)
+    else
+      load_game_callback(filename, FileOperationStatus.NOT_FOUND, "File not found", nil, nil, nil)
+    end
+  end
+end
+
+
+function love.platform.setOnSaveInitializedCallback(callback)
+  if callback then
+    callback()
+  end
+end
+
+function love.platform.setSaveGameCallback(callback)
+  save_game_callback = callback
+end
+
+function love.platform.saveGameFile(filename, data)
+  local success, msg = love.filesystem.write(filename, data)
+  if save_game_callback then
+    if success then
+      save_game_callback(filename, FileOperationStatus.SUCCESS, "", data, nil, nil)
+    else
+      save_game_callback(filename, FileOperationStatus.CLOUD_SAVE_ERROR, msg, nil, nil, nil)
+    end
+  end
+end
+
+
+-- no-ops when there's no cloud saving
+function love.platform.runLoadGameCallbacks() end
+function love.platform.runSaveGameCallbacks() end
+function love.platform.resolveConflict(file, content, conflictId) end
+
+
+function love.platform.unlockAchievement(achievementId)
+  love.filesystem.append(
+    "unlock_awards.lua",
+    string.format("love.platform.unlockAchievement(%q)\n", achievementId)
+  )
+end
+
+function love.platform.unlockAward(awardName)
+  love.filesystem.append(
+    "unlock_awards.lua",
+    string.format("love.platform.unlockAward(%q)\n", awardName)
+  )
+end
+
+
+function love.platform.event(name, ...) end
+function love.platform.hideSplashScreen() end
+function love.platform.anyButtonPressed() return false end
+
+--[[ these are checked before they're used by the game, so we don't have to
+--   support them
+function love.platform.requestReview() end
+function love.platform.requestTrackingPermission() end
+function love.platform.setProfileButtonActive(active) end
+function love.platform.authenticateLocalPlayer() end
+]]
+
+if love.graphics then
+  if love.graphics.isActive and not love.graphics.checkActive then
+    love.graphics.checkActive = love.graphics.isActive
+  end
+
+  love.graphics.beginFrame = love.graphics.beginFrame or function() end
+end
diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 4a06a2a1a5ae..ff6fb1ab4a43 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -10,26 +10,56 @@
   makeWrapper,
   makeDesktopItem,
   requireFile,
+  src ? null,
   withMods ? true,
+  withBridgePatch ? true,
   withLinuxPatch ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "balatro";
   version = "1.0.1o";
 
-  src = requireFile {
-    name = "Balatro-${finalAttrs.version}.exe";
-    url = "https://store.steampowered.com/app/2379780/Balatro/";
-    message = ''
-      Balatro cannot be automatically downloaded. Please download
-      it from Steam, locate the Balatro.exe on disk, likely in
-      ~/.local/share/Steam/steamapps/common/Balatro/, then upload it
-      to your nix store with nix-store --add-fixed sha256 Balatro.exe.
-    '';
+  src =
+    if src != null then
+      src
+    else
+      requireFile {
+        name = "Balatro-${finalAttrs.version}.exe";
+        url = "https://store.steampowered.com/app/2379780/Balatro/";
+        message = ''
+          You must own Balatro in order to install it with Nix.  The Steam,
+          Google Play, and Xbox PC versions are supported.
 
-    # Use `nix --extra-experimental-features nix-command hash file --sri --type sha256` to get the correct hash
-    hash = "sha256-DXX+FkrM8zEnNNSzesmHiN0V8Ljk+buLf5DE5Z3pP0c=";
-  };
+          - If you have the Steam version, you can use Balatro.exe.  Find it in
+
+            ~/.local/share/Steam/steamapps/common/Balatro/
+
+            and run
+
+            nix-store --add-fixed sha256 Balatro.exe
+
+          - If you have the Google Play version, you'll need to pull base.apk from
+            your device:
+
+            adb shell pm path com.playstack.balatro.android
+            adb pull ( path from above )/base.apk ~/Downloads/com.playstack.balatro.android.apk
+
+            and add it to /nix/store:
+
+            nix-prefetch-url file:///home/deck/Downloads/com.playstack.balatro.android.apk
+
+          - If you have the Xbox PC version, you can do the same with Assets.zip.
+
+          If you've used nix-prefetch-url to add it to your store, you'll need to
+          pass the resulting path to override:
+
+            balatro.override {
+              src = /nix/store/g44bp7ymc7qlkfv5f03b55cgs1wdmkzl-com.playstack.balatro.android.apk;
+            }
+        '';
+        # Use `nix --extra-experimental-features nix-command hash file --sri --type sha256` to get the correct hash
+        hash = "sha256-DXX+FkrM8zEnNNSzesmHiN0V8Ljk+buLf5DE5Z3pP0c=";
+      };
 
   srcIcon = fetchurl {
     name = "balatro.png";
@@ -70,6 +100,16 @@ stdenv.mkDerivation (finalAttrs: {
     tmpdir=$(mktemp -d)
     7z x ${finalAttrs.src} -o$tmpdir -y
 
+    ${lib.optionalString withBridgePatch ''
+      cp ${./bridge_detour.lua} $tmpdir/bridge_detour.lua
+
+      for file in main.lua engine/load_manager.lua engine/save_manager.lua; do
+        if [ -f "$tmpdir/$file" ]; then
+          sed -i '1i require("bridge_detour")' "$tmpdir/$file"
+        fi
+      done
+    ''}
+
     ${
       let
         patchMarker = "if love.system.getOS() == 'Nintendo Switch' then";
@@ -87,22 +127,20 @@ stdenv.mkDerivation (finalAttrs: {
       ''
     }
 
-    patchedExe=$(mktemp -u).zip
-    7z a $patchedExe $tmpdir/*
+    loveFile=game.love
+    7z a -tzip $loveFile $tmpdir/*
 
     runHook postBuild
   '';
 
-  # The `cat` bit is a hack suggested by whitelje (https://github.com/ethangreen-dev/lovely-injector/pull/66#issuecomment-2319615509)
-  # to make it so that lovely will pick up Balatro as the game name.
-  # The `LD_PRELOAD` bit is used to load lovely and it is the 'official' way of doing it.
-  # The `LD_LIBRARY_PATH` bit adds `curl` as that is the community standard backend for network-related mods on non-Windows systems
   installPhase = ''
     runHook preInstall
 
     install -Dm644 $srcIcon $out/share/icons/hicolor/scalable/apps/balatro.png
 
-    cat ${lib.getExe love} $patchedExe > $out/share/Balatro
+    # Packaging the love file into the executable ensures lovely finds the game's name
+    # https://github.com/ethangreen-dev/lovely-injector/pull/66#issuecomment-2319615509
+    cat ${lib.getExe love} $loveFile > $out/share/Balatro
     chmod +x $out/share/Balatro
 
     makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods ''
