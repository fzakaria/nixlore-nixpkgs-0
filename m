From: "larry" <26318510+larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlogi: bundle the agent on darwin
Date: Fri, 28 Aug 2026 00:33:03 +0000
Message-ID: <557205.patch.67b50b836d12@nixpkgs.nixlore.dev>
In-Reply-To: <557205@nixpkgs.nixlore.dev>
References: <557205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557205/commits/67b50b836d124dafe02a58ddf7c79478b0f0919f
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin build compiled only the CLI and the GUI. The GUI is a pure
IPC client: it can only auto-start the background agent from a
login-item helper nested in its own bundle, the layout upstream's
`xtask macos bundle` produces, and shows "Can't reach the background
service" forever when the helper is missing. Build the agent on every
platform and embed it on Darwin the way upstream does.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/op/openlogi/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index 1d3d98309e70..3e1aedaf5267 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -93,8 +93,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "--package=openlogi"
     "--package=openlogi-gui"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
     "--package=openlogi-agent"
   ];
 
@@ -121,7 +119,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     mkdir -p "$out/Applications" "$out/bin"
     mv "$app_path" "$out/Applications/"
+
+    # The GUI can only auto-start the agent from a login-item helper nested in
+    # its own bundle, resolved relative to its own executable (the layout
+    # upstream's `xtask macos bundle` assembles for the DMG).
+    helper="$out/Applications/OpenLogi.app/Contents/Library/LoginItems/OpenLogiAgent.app"
+
     install -Dm755 "$release_target/openlogi" "$out/bin/openlogi"
+    install -Dm755 "$release_target/openlogi-agent" "$helper/Contents/MacOS/openlogi-agent"
+    ln -s "$helper/Contents/MacOS/openlogi-agent" "$out/bin/openlogi-agent"
+
+    # Upstream's own packaging inputs, installed verbatim rather than
+    # re-authored here (they are what `xtask macos bundle` puts in the DMG).
+    install -Dm644 crates/openlogi-gui/bundle/agent-release/Info.plist \
+      "$helper/Contents/Info.plist"
+
+    # The plist ships a 0.0.0 version sentinel (xtask stamps it at bundle
+    # time); stamp the package version instead.
+    substituteInPlace "$helper/Contents/Info.plist" \
+      --replace-fail "<string>0.0.0</string>" "<string>${finalAttrs.version}</string>"
+
+    install -Dm644 crates/openlogi-gui/icon/AppIcon.icns \
+      "$helper/Contents/Resources/AppIcon.icns"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm755 "$release_target/openlogi" "$out/bin/openlogi"
