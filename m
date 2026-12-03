From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockpin: init at 2.3
Date: Thu, 03 Dec 2026 22:58:09 +0000
Message-ID: <597245.patch.c5f4f3bd95e2@nixpkgs.nixlore.dev>
In-Reply-To: <597245@nixpkgs.nixlore.dev>
References: <597245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597245/commits/c5f4f3bd95e21133494765d0098839361cad18c1
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/do/dockpin/package.nix | 70 +++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/do/dockpin/package.nix

diff --git a/pkgs/by-name/do/dockpin/package.nix b/pkgs/by-name/do/dockpin/package.nix
new file mode 100644
index 000000000000..dbfdb8c32af6
--- /dev/null
+++ b/pkgs/by-name/do/dockpin/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  swift,
+  swiftpm,
+  rcodesign,
+  open-apple-macros,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dockpin";
+  version = "2.3";
+
+  src = fetchFromGitHub {
+    owner = "green2grey";
+    repo = "DockPin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DvLpe6pp/Hc6FwsncWMg4rOeGQUjinqczJFYQWyx2hc=";
+  };
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+    rcodesign
+  ];
+
+  # SwiftUI's @State is a macro in the macOS 27 SDK.
+  buildInputs = [ open-apple-macros ];
+
+  # Leave out the Sparkle updater; Nix updates the app.
+  env.DOCKPIN_WITHOUT_SPARKLE = "1";
+
+  # Package.resolved only pins Sparkle.
+  postPatch = ''
+    rm Package.resolved
+  '';
+
+  # Bundle layout from upstream's README ("Without the built-in updater").
+  installPhase = ''
+    runHook preInstall
+
+    app=$out/Applications/DockPin.app/Contents
+    mkdir -p $app/MacOS $app/Resources
+    cp "$(swiftpmBinPath)/DockPin" $app/MacOS/
+    cp DockPin.icns CHANGELOG.md $app/Resources/
+    cp -R Resources/*.lproj $app/Resources/
+    # Drop Sparkle's SU* keys and their values.
+    sed '/<key>SU[A-Za-z]*<\/key>/{N;d;}' Info.plist > $app/Info.plist
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    rcodesign sign --binary-identifier com.green2grey.DockPin $out/Applications/DockPin.app
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Menu bar app that keeps the macOS Dock on the display you choose";
+    homepage = "https://github.com/green2grey/DockPin";
+    changelog = "https://github.com/green2grey/DockPin/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tioan ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
