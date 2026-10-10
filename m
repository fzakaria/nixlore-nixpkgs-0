From: "Maximilian Kapra" <maximilian@kapra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dinky: init at 0.28
Date: Sat, 10 Oct 2026 12:42:34 +0000
Message-ID: <572474.patch.3440250de886@nixpkgs.nixlore.dev>
In-Reply-To: <572474@nixpkgs.nixlore.dev>
References: <572474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572474/commits/3440250de88635f0a8bdbd21ae1148dfd4387966
X-GitHub-Login: mkapra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinky/package.nix          | 78 +++++++++++++++++++++
 pkgs/by-name/di/dinky/remove-sparkle.patch | 80 ++++++++++++++++++++++
 2 files changed, 158 insertions(+)
 create mode 100644 pkgs/by-name/di/dinky/package.nix
 create mode 100644 pkgs/by-name/di/dinky/remove-sparkle.patch

diff --git a/pkgs/by-name/di/dinky/package.nix b/pkgs/by-name/di/dinky/package.nix
new file mode 100644
index 000000000000..6dc017213aba
--- /dev/null
+++ b/pkgs/by-name/di/dinky/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  swiftPackages,
+  swift,
+  swiftpm,
+  libicns,
+  fetchSwiftPMDeps,
+  fetchFromGitHub,
+}:
+
+swiftPackages.stdenv.mkDerivation (finalAttrs: {
+  pname = "dinky";
+  version = "0.28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mikker";
+    repo = "Dinky";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q9LyyzlTQzNOtqZMPhpNSFZ5mKbr8fQDL3h5MtVCy1w=";
+  };
+
+  patches = [
+    ./remove-sparkle.patch
+  ];
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
+    hash = "sha256-oCxMSLRMIeVZbOgvbEJzY0HBEri0jRY5k7cyDJnXmm8=";
+  };
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+    libicns
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    app=$out/Applications/dinky.app
+    install -Dm755 "$(swiftpmBinPath)/dinky" $app/Contents/MacOS/dinky
+
+    mkdir -p $app/Contents/Resources
+    png2icns $app/Contents/Resources/Dinky.icns docs/assets/icon.png
+
+    substitute Resources/Info.plist $app/Contents/Info.plist \
+      --replace-fail '<string>VERSION</string>' '<string>${finalAttrs.version}</string>' \
+      --replace-fail '<string>BUILD</string>' '<string>${finalAttrs.version}</string>' \
+      --replace-fail '<key>LSUIElement</key>' \
+                     '<key>CFBundleIconFile</key><string>Dinky</string><key>LSUIElement</key>'
+
+    mkdir -p $out/bin
+    ln -s $app/Contents/MacOS/dinky $out/bin/dinky
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "tiling wm for macOS. No honey, we have hyprland at home";
+    longDescription = ''
+      Tiling window manager for macOS that leaves System Integrity Protection on
+    '';
+    homepage = "https://github.com/mikker/Dinky";
+    changelog = "https://github.com/mikker/Dinky/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mkapra ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "dinky";
+  };
+})
diff --git a/pkgs/by-name/di/dinky/remove-sparkle.patch b/pkgs/by-name/di/dinky/remove-sparkle.patch
new file mode 100644
index 000000000000..af6f57d045fd
--- /dev/null
+++ b/pkgs/by-name/di/dinky/remove-sparkle.patch
@@ -0,0 +1,80 @@
+--- a/Package.resolved
++++ b/Package.resolved
+@@ -2,15 +2,6 @@
+   "originHash" : "cec9fab1e9ac4e5acb54b8ee7f67a205fcdff147b17500aba3055fc1d909025d",
+   "pins" : [
+     {
+-      "identity" : "sparkle",
+-      "kind" : "remoteSourceControl",
+-      "location" : "https://github.com/sparkle-project/Sparkle",
+-      "state" : {
+-        "revision" : "ac2def288cbff5cfc7df3ffef6abdf45b72bcb0a",
+-        "version" : "2.9.6"
+-      }
+-    },
+-    {
+       "identity" : "tomldecoder",
+       "kind" : "remoteSourceControl",
+       "location" : "https://github.com/dduan/TOMLDecoder",
+--- a/Package.swift
++++ b/Package.swift
+@@ -6,7 +6,6 @@
+     platforms: [.macOS(.v15)],
+     dependencies: [
+         .package(url: "https://github.com/dduan/TOMLDecoder", exact: "0.4.4"),
+-        .package(url: "https://github.com/sparkle-project/Sparkle", exact: "2.9.6"),
+     ],
+     targets: [
+         // Private SkyLight and CGS calls. Objective-C, capability checked, nothing else lives here.
+@@ -64,8 +63,7 @@
+         .executableTarget(
+             name: "dinky",
+             dependencies: [
+-                "DinkyPrivate", "DinkyLayout", "DinkyConfig", "DinkyCommands", "DinkySocket",
+-                .product(name: "Sparkle", package: "Sparkle"),
++                "DinkyPrivate", "DinkyLayout", "DinkyConfig", "DinkyCommands", "DinkySocket"
+             ],
+             swiftSettings: [.swiftLanguageMode(.v5)],
+             // The app bundle carries Sparkle.framework in Contents/Frameworks.
+--- a/Sources/dinky/App.swift
++++ b/Sources/dinky/App.swift
+@@ -1,7 +1,6 @@
+ import AppKit
+ import DinkyConfig
+ import DinkyPrivate
+-import Sparkle
+ 
+ // `dinky app`: a menu bar item showing the focused display's workspace number, with commands as menu
+ // items, and the socket the CLI talks to.
+@@ -27,10 +26,6 @@
+     private var socket: SocketServer?
+     private let onboarding = Onboarding()
+     private var signals: [DispatchSourceSignal] = []
+-    // Only a bundle carries the feed URL; a bare debug binary would otherwise show an "Unable to Check
+-    // For Updates" alert at launch that blocks the socket until dismissed.
+-    private let updater = SPUStandardUpdaterController(startingUpdater: Bundle.main.infoDictionary?["SUFeedURL"] != nil,
+-                                                       updaterDelegate: nil, userDriverDelegate: nil)
+ 
+     func applicationDidFinishLaunching(_ note: Notification) {
+         AppState.shared.loadConfig()
+@@ -209,9 +204,6 @@
+             menu.addItem(item("Restore \(recoverable) windows from the previous session", "recover"))
+         }
+         menu.addItem(.separator())
+-        let updates = NSMenuItem(title: "Check for Updates…", action: #selector(checkForUpdates(_:)), keyEquivalent: "")
+-        updates.target = self
+-        menu.addItem(updates)
+         menu.addItem(NSMenuItem(title: "Quit dinky", action: #selector(NSApplication.terminate(_:)), keyEquivalent: ""))
+     }
+ 
+@@ -251,10 +243,6 @@
+         return it
+     }
+ 
+-    @objc private func checkForUpdates(_ sender: Any?) {
+-        updater.checkForUpdates(sender)
+-    }
+-
+     @objc private func runCommand(_ sender: NSMenuItem) {
+         guard let commands = sender.representedObject as? [String] else { return }
+         for command in commands {
