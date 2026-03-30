From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskexplorer: init at 2.1.0
Date: Mon, 30 Mar 2026 14:11:44 +0000
Message-ID: <505017.patch.f18f3898bf0d@nixpkgs.nixlore.dev>
In-Reply-To: <505017@nixpkgs.nixlore.dev>
References: <505017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505017/commits/f18f3898bf0d345917f6d5d070ad472711388dad
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/ta/taskexplorer/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ta/taskexplorer/package.nix

diff --git a/pkgs/by-name/ta/taskexplorer/package.nix b/pkgs/by-name/ta/taskexplorer/package.nix
new file mode 100644
index 000000000000..599cd2f047b1
--- /dev/null
+++ b/pkgs/by-name/ta/taskexplorer/package.nix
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
+  pname = "taskexplorer";
+  version = "2.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/objective-see/TaskExplorer/releases/download/v${finalAttrs.version}/TaskExplorer_${finalAttrs.version}.zip";
+    hash = "sha256-v1CfFMq9raqBvDUJ0ZW4ZG7iA866FauibSbGuIJCLM0=";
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
+    cp -R TaskExplorer.app $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.has-app = runCommand "taskexplorer-has-app" { } ''
+      test -d "${finalAttrs.finalPackage}/Applications/TaskExplorer.app"
+      test -x "${finalAttrs.finalPackage}/Applications/TaskExplorer.app/Contents/MacOS/TaskExplorer"
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "macOS task and process monitor with VirusTotal integration";
+    homepage = "https://objective-see.org/products/taskexplorer.html";
+    changelog = "https://github.com/objective-see/TaskExplorer/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/objective-see/TaskExplorer/releases";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "TaskExplorer";
+  };
+})
