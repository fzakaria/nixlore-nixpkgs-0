From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] harper-desktop: check installed bundle version and signature
Date: Fri, 16 Oct 2026 21:18:48 +0000
Message-ID: <574988.patch.d59fcb5dc3cb@nixpkgs.nixlore.dev>
In-Reply-To: <574988@nixpkgs.nixlore.dev>
References: <574988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574988/commits/d59fcb5dc3cbf85d2d6835cb2a204acef95922f0
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ha/harper-desktop/package.nix | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index 751e8d60146d..4be9ff4b332b 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   undmg,
   nix-update-script,
+  re-plistbuddy,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -37,6 +38,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # stable macOS Accessibility permissions.
   dontFixup = true;
 
+  nativeInstallCheckInputs = [ re-plistbuddy ];
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    app="$out/Applications/Harper.app"
+    plist="$app/Contents/Info.plist"
+    bundleVersion=$(PlistBuddy -c 'Print :CFBundleShortVersionString' "$plist")
+    if [[ "$bundleVersion" != "$version" ]]; then
+      echo "Expected Harper version $version, found $bundleVersion" >&2
+      exit 1
+    fi
+
+    executable=$(PlistBuddy -c 'Print :CFBundleExecutable' "$plist")
+    test -n "$executable"
+    test -x "$app/Contents/MacOS/$executable"
+
+    # rcodesign verify only supports individual Mach-O files, not app bundles.
+    /usr/bin/codesign --verify --deep --strict --verbose=2 "$app"
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
