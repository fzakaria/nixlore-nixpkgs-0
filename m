From: "Tomasz Feliksik" <tomasz.feliksik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openlogi: move the darwin plists into files
Date: Tue, 13 Oct 2026 19:34:46 +0000
Message-ID: <573733.patch.ce1ffaae4b7c@nixpkgs.nixlore.dev>
In-Reply-To: <573733@nixpkgs.nixlore.dev>
References: <573733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573733/commits/ce1ffaae4b7c29a6597f09c9880d874419866647
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launch-agent plist was written by a heredoc in installPhase, and the
camera usage description spliced into Info.plist by a string
substitution. Both now live next to package.nix: the launch agent is
installed as is, and the extra Info.plist keys are merged with
PlistBuddy. The bundle carries the same keys as before.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../by-name/op/openlogi/info-plist-keys.plist |  8 +++++
 .../openlogi/org.openlogi.agent.service.plist | 15 +++++++++
 pkgs/by-name/op/openlogi/package.nix          | 31 +++++--------------
 3 files changed, 31 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/op/openlogi/info-plist-keys.plist
 create mode 100644 pkgs/by-name/op/openlogi/org.openlogi.agent.service.plist

diff --git a/pkgs/by-name/op/openlogi/info-plist-keys.plist b/pkgs/by-name/op/openlogi/info-plist-keys.plist
new file mode 100644
index 000000000000..0c39b8212fe3
--- /dev/null
+++ b/pkgs/by-name/op/openlogi/info-plist-keys.plist
@@ -0,0 +1,8 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+  <key>NSCameraUsageDescription</key>
+  <string>OpenLogi previews your Logitech webcam locally. Video never leaves your Mac.</string>
+</dict>
+</plist>
diff --git a/pkgs/by-name/op/openlogi/org.openlogi.agent.service.plist b/pkgs/by-name/op/openlogi/org.openlogi.agent.service.plist
new file mode 100644
index 000000000000..4df7751c1008
--- /dev/null
+++ b/pkgs/by-name/op/openlogi/org.openlogi.agent.service.plist
@@ -0,0 +1,15 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+  <key>BundleProgram</key>
+  <string>Contents/Library/LoginItems/OpenLogi Agent.app/Contents/MacOS/openlogi-agent</string>
+  <key>KeepAlive</key>
+  <dict>
+    <key>SuccessfulExit</key>
+    <false/>
+  </dict>
+  <key>Label</key>
+  <string>org.openlogi.agent.service</string>
+</dict>
+</plist>
diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 5ceecf269af0..63b5c5271e0a 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -13,6 +13,7 @@
   makeBinaryWrapper,
   nix-update-script,
   pkg-config,
+  re-plistbuddy,
   versionCheckHook,
   vulkan-loader,
   wayland,
@@ -73,6 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cargo-bundle
+    re-plistbuddy
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     makeBinaryWrapper
@@ -168,30 +170,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "$out/bin/openlogi-agent"
 
     # Bundled launch agent, registered through SMAppService.
-    mkdir -p "$app/Contents/Library/LaunchAgents"
-    cat > "$app/Contents/Library/LaunchAgents/org.openlogi.agent.service.plist" <<'EOF'
-    <?xml version="1.0" encoding="UTF-8"?>
-    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
-    <plist version="1.0">
-    <dict>
-      <key>BundleProgram</key>
-      <string>Contents/Library/LoginItems/OpenLogi Agent.app/Contents/MacOS/openlogi-agent</string>
-      <key>KeepAlive</key>
-      <dict>
-        <key>SuccessfulExit</key>
-        <false/>
-      </dict>
-      <key>Label</key>
-      <string>org.openlogi.agent.service</string>
-    </dict>
-    </plist>
-    EOF
+    install -Dm644 ${./org.openlogi.agent.service.plist} \
+      "$app/Contents/Library/LaunchAgents/org.openlogi.agent.service.plist"
 
-    # The webcam preview needs a camera usage description, or macOS terminates
-    # the app on first access.
-    substituteInPlace "$app/Contents/Info.plist" \
-      --replace-fail "<key>CFBundleIdentifier</key>" \
-      "<key>NSCameraUsageDescription</key><string>OpenLogi previews your Logitech webcam locally. Video never leaves your Mac.</string><key>CFBundleIdentifier</key>"
+    # Keys upstream's `xtask macos package` stamps after cargo-bundle: the
+    # camera usage description, without which macOS terminates the app on
+    # first access.
+    PlistBuddy -c "Merge ${./info-plist-keys.plist}" "$app/Contents/Info.plist"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm755 "$release_target/openlogi" "$out/bin/openlogi"
