From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] periphery: init at 3.7.4
Date: Mon, 18 May 2026 13:30:26 +0000
Message-ID: <521574.patch.cf4b4a12ad7b@nixpkgs.nixlore.dev>
In-Reply-To: <521574@nixpkgs.nixlore.dev>
References: <521574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521574/commits/cf4b4a12ad7b5bcd6ae79c417283eb17e5382bb5
X-GitHub-Login: jeremystucki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/periphery/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pe/periphery/package.nix

diff --git a/pkgs/by-name/pe/periphery/package.nix b/pkgs/by-name/pe/periphery/package.nix
new file mode 100644
index 000000000000..03a52e404ca1
--- /dev/null
+++ b/pkgs/by-name/pe/periphery/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "periphery";
+  version = "3.7.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/peripheryapp/periphery/releases/download/${finalAttrs.version}/periphery-${finalAttrs.version}.zip";
+    hash = "sha256-p40+MvqHczG3iuWU+l0uOS96Zkxv/p88CBhs90b3168=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 periphery $out/bin/periphery
+    install -Dm755 libIndexStore.dylib $out/bin/libIndexStore.dylib
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unused code detector for Swift projects";
+    homepage = "https://github.com/peripheryapp/periphery";
+    changelog = "https://github.com/peripheryapp/periphery/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "periphery";
+    maintainers = with lib.maintainers; [ jeremystucki ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
