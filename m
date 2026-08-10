From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhs: init at 1.6.0
Date: Mon, 10 Aug 2026 17:52:07 +0000
Message-ID: <551218.patch.28eb5a31b1ac@nixpkgs.nixlore.dev>
In-Reply-To: <551218@nixpkgs.nixlore.dev>
References: <551218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551218/commits/28eb5a31b1acce295ea3ed7eb95f8c280b2affa8
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhs/package.nix | 75 +++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/dh/dhs/package.nix

diff --git a/pkgs/by-name/dh/dhs/package.nix b/pkgs/by-name/dh/dhs/package.nix
new file mode 100644
index 000000000000..5aca9f8baeb1
--- /dev/null
+++ b/pkgs/by-name/dh/dhs/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dhs";
+  version = "1.6.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/objective-see/DylibHijackScanner/releases/download/v${finalAttrs.version}/DHS_${finalAttrs.version}.zip";
+    hash = "sha256-/hK97BtFdwlll0+MiF9UirSGghm1Z9pPTuwFVuuyk6Q=";
+
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R DHS.app "$out/Applications/DHS.app"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/DHS.app/Contents/MacOS/DHS $out/bin/dhs
+  '';
+
+  dontFixup = true; # Preserve upstream's notarized app bundle and system extension signature.
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "dhs";
+    description = "Dylib Hijack Scanner";
+    longDescription = ''
+      Dylib Hijack Scanner or DHS, is a simple utility that will scan
+      your computer for applications that are either susceptible to
+      dylib hijacking or have been hijacked.
+    '';
+    homepage = "https://objective-see.org/products/dhs.html";
+    downloadPage = "https://github.com/objective-see/DylibHijackScanner/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/objective-see/DylibHijackScanner/releases";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "objective-see";
+        product = "dhs";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "github";
+        namespace = "objective-see";
+        name = "dhs";
+        version = finalAttrs.version;
+      };
+    };
+    maintainers = with lib.maintainers; [
+      KristijanZic
+    ];
+  };
+})
