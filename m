From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] license-plist: init at 3.27.7
Date: Tue, 12 May 2026 11:16:58 +0000
Message-ID: <519335.patch.9b556d8f14f8@nixpkgs.nixlore.dev>
In-Reply-To: <519335@nixpkgs.nixlore.dev>
References: <519335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519335/commits/9b556d8f14f87012ce74d6f54eaea0c6bbbdc655
X-GitHub-Login: jeremystucki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/license-plist/package.nix | 46 +++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/li/license-plist/package.nix

diff --git a/pkgs/by-name/li/license-plist/package.nix b/pkgs/by-name/li/license-plist/package.nix
new file mode 100644
index 000000000000..95ade33eaca5
--- /dev/null
+++ b/pkgs/by-name/li/license-plist/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "license-plist";
+  version = "3.27.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/mono0926/LicensePlist/releases/download/${finalAttrs.version}/portable_licenseplist.zip";
+    hash = "sha256-Z8jDFRZj0s6X+edexNZ0Qx2qUC8Bm2GC9uOrKWbXtCI=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 license-plist $out/bin/license-plist
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "License list generator for iOS application dependencies";
+    homepage = "https://github.com/mono0926/LicensePlist";
+    changelog = "https://github.com/mono0926/LicensePlist/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "license-plist";
+    maintainers = with lib.maintainers; [ jeremystucki ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
