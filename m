From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentabletdriver-bin: init at 0.6.7
Date: Tue, 05 May 2026 02:44:08 +0000
Message-ID: <516713.patch.9324f36d26b7@nixpkgs.nixlore.dev>
In-Reply-To: <516713@nixpkgs.nixlore.dev>
References: <516713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516713/commits/9324f36d26b74f852fc41ba63ac24d8b2949efe1
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a package for [OpenTabletDriver] for macOS.

Currently, the project does not have proper AArch64 support for macOS,
so a build from source doesn't work properly (I tried). It might work
for x86_64-darwin, but since that is going to be deprecated for Nixpkgs
quite soon, I figured there wasn't any point in testing it.

[OpenTabletDriver]: https://github.com/OpenTabletDriver/OpenTabletDriver
---
 .../op/opentabletdriver-bin/package.nix       | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/op/opentabletdriver-bin/package.nix

diff --git a/pkgs/by-name/op/opentabletdriver-bin/package.nix b/pkgs/by-name/op/opentabletdriver-bin/package.nix
new file mode 100644
index 000000000000..9678163dec62
--- /dev/null
+++ b/pkgs/by-name/op/opentabletdriver-bin/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  nix-update-script,
+  versionCheckHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "opentabletdriver-bin";
+  version = "0.6.7";
+
+  src = fetchurl {
+    url = "https://github.com/OpenTabletDriver/OpenTabletDriver/releases/download/v${finalAttrs.version}/OpenTabletDriver-${finalAttrs.version}_osx-x64.tar.gz";
+    hash = "sha256-xLDZ6yrujue+EtDfgPlh6gpyNfVLX1miti76m57EkQ4=";
+  };
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postInstall = ''
+    mkdir -p $out/Applications
+    cp -r OpenTabletDriver.app $out/Applications/
+    makeWrapper $out/Applications/OpenTabletDriver.app/Contents/MacOS/OpenTabletDriver.Console $out/bin/${finalAttrs.meta.mainProgram}
+    makeWrapper $out/Applications/OpenTabletDriver.app/Contents/MacOS/OpenTabletDriver.Daemon $out/bin/otd-daemon
+    makeWrapper $out/Applications/OpenTabletDriver.app/Contents/MacOS/OpenTabletDriver.UX.MacOS $out/bin/otd-gui
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/OpenTabletDriver/OpenTabletDriver/releases/tag/v${finalAttrs.version}";
+    description = "Open source, cross-platform, user-mode tablet driver";
+    homepage = "https://opentabletdriver.net/";
+    license = lib.licenses.lgpl3Plus;
+    mainProgram = "otd";
+    maintainers = with lib.maintainers; [ MysteryBlokHed ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
