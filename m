From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dylibhijackscanner: init at 1.6.0
Date: Mon, 30 Mar 2026 14:10:32 +0000
Message-ID: <505015.patch.24bf4d0c3c5e@nixpkgs.nixlore.dev>
In-Reply-To: <505015@nixpkgs.nixlore.dev>
References: <505015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505015/commits/24bf4d0c3c5e8b0580caf70f82b4284d271e6040
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 .../by-name/dy/dylibhijackscanner/package.nix | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/dy/dylibhijackscanner/package.nix

diff --git a/pkgs/by-name/dy/dylibhijackscanner/package.nix b/pkgs/by-name/dy/dylibhijackscanner/package.nix
new file mode 100644
index 000000000000..33a696970712
--- /dev/null
+++ b/pkgs/by-name/dy/dylibhijackscanner/package.nix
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
+  pname = "dylibhijackscanner";
+  version = "1.6.0";
+
+  src = fetchurl {
+    url = "https://github.com/objective-see/DylibHijackScanner/releases/download/v${finalAttrs.version}/DHS_${finalAttrs.version}.zip";
+    hash = "sha256-PnL/pVkzKvtlqDv7w7WXMGSqyaQk3unMi8V+Y/htco8=";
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
+    cp -R DHS.app $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.has-app = runCommand "dylibhijackscanner-has-app" { } ''
+      test -d "${finalAttrs.finalPackage}/Applications/DHS.app"
+      test -x "${finalAttrs.finalPackage}/Applications/DHS.app/Contents/MacOS/DHS"
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "macOS tool that enumerates dylibs and detects hijackers per Apple guidelines";
+    homepage = "https://objective-see.org/products/dhs.html";
+    changelog = "https://github.com/objective-see/DylibHijackScanner/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/objective-see/DylibHijackScanner/releases";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "DHS";
+  };
+})
