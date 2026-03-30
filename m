From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ransomwhere: init at 2.1.2
Date: Mon, 30 Mar 2026 14:06:13 +0000
Message-ID: <505013.patch.7ceb1014f271@nixpkgs.nixlore.dev>
In-Reply-To: <505013@nixpkgs.nixlore.dev>
References: <505013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505013/commits/7ceb1014f271b2cad352db02861f0028d7144e6d
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/ra/ransomwhere/package.nix | 58 +++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ra/ransomwhere/package.nix

diff --git a/pkgs/by-name/ra/ransomwhere/package.nix b/pkgs/by-name/ra/ransomwhere/package.nix
new file mode 100644
index 000000000000..838e16306cdb
--- /dev/null
+++ b/pkgs/by-name/ra/ransomwhere/package.nix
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
+  pname = "ransomwhere";
+  version = "2.1.2";
+
+  src = fetchurl {
+    url = "https://github.com/objective-see/RansomWhere/releases/download/v${finalAttrs.version}/RansomWhere_${finalAttrs.version}.zip";
+    hash = "sha256-CqH+Mpnz1uurMMlBCVHPvEzO5oiptHV+Ser9K4PCohQ=";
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
+    cp -R "RansomWhere Installer.app" $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.has-app = runCommand "ransomwhere-has-app" { } ''
+      test -d "${finalAttrs.finalPackage}/Applications/RansomWhere Installer.app"
+      test -x "${finalAttrs.finalPackage}/Applications/RansomWhere Installer.app/Contents/MacOS/RansomWhere Installer"
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "macOS tool that monitors file I/O for rapid encryption typical of ransomware";
+    homepage = "https://objective-see.org/products/ransomwhere.html";
+    changelog = "https://github.com/objective-see/RansomWhere/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/objective-see/RansomWhere/releases";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "RansomWhere Installer";
+  };
+})
