From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: refactor to use darwin.installBinaryPackage (bartender)
Date: Sun, 07 Sep 2025 11:32:46 +0000
Message-ID: <440894.patch.69d3c5ec46f0@nixpkgs.nixlore.dev>
In-Reply-To: <440894@nixpkgs.nixlore.dev>
References: <440894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440894/commits/69d3c5ec46f0b051f6f65a227e969376df0f1b24
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/bartender/default.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/bartender/default.nix

diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
new file mode 100644
index 000000000000..c5272cb42e2d
--- /dev/null
+++ b/pkgs/os-specific/darwin/bartender/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchurl,
+  darwin,
+}:
+
+darwin.installBinaryPackage (finalAttrs: {
+  pname = "bartender";
+  version = "5.2.3";
+
+  src = fetchurl {
+    name = "Bartender ${lib.versions.major finalAttrs.version}.dmg";
+    url = "https://www.macbartender.com/B2/updates/${
+      builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }/Bartender%20${lib.versions.major finalAttrs.version}.dmg";
+    hash = "sha256-G1XL6o5Rk/U5SsT/Q5vWaVSg0qerfzVizjFmudWAI3E=";
+  };
+
+  appName = "Bartender ${lib.versions.major finalAttrs.version}.app";
+
+  meta = {
+    description = "Take control of your menu bar";
+    longDescription = ''
+      Bartender is an award-winning app for macOS that superpowers your menu
+      bar, giving you total control over your menu bar items, what's displayed,
+      and when, with menu bar items only showing when you need them.
+      Bartender improves your workflow with quick reveal, search, custom
+      hotkeys and triggers, and lots more.
+    '';
+    homepage = "https://www.macbartender.com";
+    changelog = "https://www.macbartender.com/Bartender${lib.versions.major finalAttrs.version}/release_notes/";
+    license = [ lib.licenses.unfree ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      stepbrobd
+      DimitarNestorov
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+  };
+})
