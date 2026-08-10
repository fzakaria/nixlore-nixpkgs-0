From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kextviewr: init at 2.0.0
Date: Mon, 10 Aug 2026 19:11:57 +0000
Message-ID: <551231.patch.0efa44ee5073@nixpkgs.nixlore.dev>
In-Reply-To: <551231@nixpkgs.nixlore.dev>
References: <551231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551231/commits/0efa44ee5073e21333b92f78bcca1809b52833b3
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kextviewr/package.nix | 74 +++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ke/kextviewr/package.nix

diff --git a/pkgs/by-name/ke/kextviewr/package.nix b/pkgs/by-name/ke/kextviewr/package.nix
new file mode 100644
index 000000000000..93bbb48ecd1d
--- /dev/null
+++ b/pkgs/by-name/ke/kextviewr/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kextviewr";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://github.com/objective-see/KextViewr/releases/download/v${finalAttrs.version}/KextViewr_${finalAttrs.version}.zip";
+    hash = "sha256-caTfGRmp8XycOC6+ev1EsDQd4etLVvE9Nb32Nqj27zw=";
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
+    cp -R KextViewr.app "$out/Applications/KextViewr.app"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/KextViewr.app/Contents/MacOS/KextViewr $out/bin/kextviewr
+  '';
+
+  dontFixup = true; # Preserve upstream's notarized app bundle and system extension signature.
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "kextviewr";
+    description = "KextViewr is a simple utility that shows you all modules on that are loaded in the OS kernel";
+    longDescription = ''
+      For each loaded kext, it provides information such as their
+      collection (boot, auxiliary, etc.), size, address, and more.
+    '';
+    homepage = "https://objective-see.org/products/kextviewr.html";
+    downloadPage = "https://github.com/objective-see/KextViewr/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/objective-see/KextViewr/releases";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "objective-see";
+        product = "kextviewr";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "github";
+        namespace = "objective-see";
+        name = "kextviewr";
+        version = finalAttrs.version;
+      };
+    };
+    maintainers = with lib.maintainers; [
+      KristijanZic
+    ];
+  };
+})
