From: "Mats Julius Funke" <125814808+matsjfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] langdock: init at 1.1.6
Date: Wed, 25 Nov 2026 09:37:27 +0000
Message-ID: <592957.patch.a45f8a8fc64d@nixpkgs.nixlore.dev>
In-Reply-To: <592957@nixpkgs.nixlore.dev>
References: <592957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592957/commits/a45f8a8fc64d5c28ebef2fe5bffc80870b6b47c6
X-GitHub-Login: matsjfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Langdock Code / Opus 5.5
---
 pkgs/by-name/la/langdock/package.nix | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/la/langdock/package.nix

diff --git a/pkgs/by-name/la/langdock/package.nix b/pkgs/by-name/la/langdock/package.nix
new file mode 100644
index 000000000000..83d9eec0c1f9
--- /dev/null
+++ b/pkgs/by-name/la/langdock/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "langdock";
+  version = "1.1.6";
+
+  src = fetchurl {
+    url = "https://desktop.langdock.com/global/stable/Langdock-${finalAttrs.version}.zip";
+    hash = "sha512-38hJ2iCSRh20JJQbWaaxzvZImSB6icUiy2IuMrC0zGC85eRxdkEtoyaMLbsO+afIzGfqbnPaRJDVGIsV5ZseAA==";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  # Keep the signed app bundle untouched
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R Langdock.app $out/Applications/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeShellScript "update-langdock" ''
+    set -euo pipefail
+    feed=$(${lib.getExe curl} -fsSL https://desktop.langdock.com/global/stable/latest-mac.yml)
+    version=$(${lib.getExe jq} -r .version <<< "$feed")
+    hash="sha512-$(${lib.getExe jq} -r .sha512 <<< "$feed")"
+    ${lib.getExe' common-updater-scripts "update-source-version"} langdock "$version" "$hash"
+  '';
+
+  meta = {
+    description = "Desktop app for the Langdock AI platform";
+    homepage = "https://langdock.com/products/desktop";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      matsjfunke
+    ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+  };
+})
