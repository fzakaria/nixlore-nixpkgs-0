From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsyoursign: init at 3.2.1
Date: Mon, 30 Mar 2026 14:08:26 +0000
Message-ID: <505014.patch.ae8242e65add@nixpkgs.nixlore.dev>
In-Reply-To: <505014@nixpkgs.nixlore.dev>
References: <505014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505014/commits/ae8242e65add0dd812c83ad6c3f0afd634bc436a
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/wh/whatsyoursign/package.nix | 58 +++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/wh/whatsyoursign/package.nix

diff --git a/pkgs/by-name/wh/whatsyoursign/package.nix b/pkgs/by-name/wh/whatsyoursign/package.nix
new file mode 100644
index 000000000000..b5110264f6f2
--- /dev/null
+++ b/pkgs/by-name/wh/whatsyoursign/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+  runCommand,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "whatsyoursign";
+  version = "3.2.1";
+
+  src = fetchurl {
+    url = "https://github.com/objective-see/WhatsYourSign/releases/download/v${finalAttrs.version}/WhatsYourSign_${finalAttrs.version}.zip";
+    hash = "sha256-lO4c3MWbWkTgaA3bzn0HDZXewx5QLfs5zOhh5nan+Tg=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -R "WhatsYourSign Installer.app" $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.has-app = runCommand "whatsyoursign-has-app" { } ''
+      test -d "${finalAttrs.finalPackage}/Applications/WhatsYourSign Installer.app"
+      test -x "${finalAttrs.finalPackage}/Applications/WhatsYourSign Installer.app/Contents/MacOS/WhatsYourSign Installer"
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "macOS Finder extension that shows code signing and hash info for files";
+    homepage = "https://objective-see.org/products/whatsyoursign.html";
+    changelog = "https://github.com/objective-see/WhatsYourSign/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/objective-see/WhatsYourSign/releases";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "WhatsYourSign Installer";
+  };
+})
