From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] donotdisturb: init at 1.3.0
Date: Mon, 30 Mar 2026 14:02:34 +0000
Message-ID: <505011.patch.aafb5ff7efb7@nixpkgs.nixlore.dev>
In-Reply-To: <505011@nixpkgs.nixlore.dev>
References: <505011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505011/commits/aafb5ff7efb7d43add3597ff3af53ac0bca91606
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/do/donotdisturb/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/do/donotdisturb/package.nix

diff --git a/pkgs/by-name/do/donotdisturb/package.nix b/pkgs/by-name/do/donotdisturb/package.nix
new file mode 100644
index 000000000000..7c7dd732588f
--- /dev/null
+++ b/pkgs/by-name/do/donotdisturb/package.nix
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
+  pname = "donotdisturb";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/objective-see/DoNotDisturb/releases/download/${finalAttrs.version}/DoNotDisturb_${finalAttrs.version}.zip";
+    hash = "sha256-AA486PWr0TE7u2A8QBob4LXPTxFkTTbx1dOCdFB5/cM=";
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
+    cp -R "Do Not Disturb Installer.app" $out/Applications/
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.has-app = runCommand "donotdisturb-has-app" { } ''
+      test -d "${finalAttrs.finalPackage}/Applications/Do Not Disturb Installer.app"
+      test -x "${finalAttrs.finalPackage}/Applications/Do Not Disturb Installer.app/Contents/MacOS/Do Not Disturb Installer"
+      touch $out
+    '';
+  };
+
+  meta = {
+    description = "macOS tool that alerts you when the lid opens or the machine wakes";
+    homepage = "https://objective-see.org/products/dnd.html";
+    changelog = "https://github.com/objective-see/DoNotDisturb/releases/tag/${finalAttrs.version}";
+    downloadPage = "https://github.com/objective-see/DoNotDisturb/releases";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ kaynetik ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "Do Not Disturb Installer";
+  };
+})
