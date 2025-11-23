From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] extism-js: init at 1.5.1
Date: Sun, 23 Nov 2025 12:28:30 +0000
Message-ID: <464249.patch.12d62591c846@nixpkgs.nixlore.dev>
In-Reply-To: <464249@nixpkgs.nixlore.dev>
References: <464249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464249/commits/12d62591c846ad36b85b53b39467dec593261d6f
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 936f1a6066df7b5c4972e78cf3f1b7b9811c6d33)
---
 pkgs/by-name/ex/extism-js/package.nix | 74 +++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ex/extism-js/package.nix

diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
new file mode 100644
index 000000000000..6c7d2e8d217c
--- /dev/null
+++ b/pkgs/by-name/ex/extism-js/package.nix
@@ -0,0 +1,74 @@
+# Building this from source requires cross-compiling Rust to wasm32-wasip1.
+# An attempt to do so was made in https://github.com/NixOS/nixpkgs/pull/463349.
+# FIXME revisit once https://github.com/NixOS/nixpkgs/pull/463720 is merged
+
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  libgcc,
+  stdenvNoCC,
+  versionCheckHook,
+}:
+
+let
+  version = "1.5.1";
+  tag = "v${version}";
+  system = lib.replaceStrings [ "darwin" ] [ "macos" ] stdenvNoCC.hostPlatform.system;
+  hashes = {
+    aarch64-darwin = "sha256-BHld8Dwwd6fexc05oHOIawa5PtGZAI61wQGWE8T+iMs=";
+    aarch64-linux = "sha256-KM3/y31OdLmEAcc48TSLmXei2GD6FhOHYlD7W/ErP+I=";
+    x86_64-darwin = "sha256-cE0JJK92pTJyGnHEZ7wA6+dpMvVOTMzFM2Mkwfy5kbQ=";
+    x86_64-linux = "sha256-9qSjqPFmUaUnpGQ/ldIpyFSgTWbUYozcckpYxpm5PJU=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "extism-js";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/extism/js-pdk/releases/download/${tag}/extism-js-${system}-${tag}.gz";
+    hash = hashes.${stdenvNoCC.hostPlatform.system};
+  };
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    gunzip -cf "$src" > extism-js
+
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    libgcc
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/bin extism-js
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/extism/js-pdk/releases/tag/${tag}";
+    description = "Write Extism plugins in JavaScript & TypeScript";
+    homepage = "https://github.com/extism/js-pdk";
+    license = lib.licenses.bsd3;
+    mainProgram = "extism-js";
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.attrNames hashes;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
