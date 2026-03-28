From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactrix: init at 0.3.0
Date: Sat, 28 Mar 2026 00:55:04 +0000
Message-ID: <504268.patch.f2fbaa1fd341@nixpkgs.nixlore.dev>
In-Reply-To: <504268@nixpkgs.nixlore.dev>
References: <504268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504268/commits/f2fbaa1fd3412904838d13fe02b4a5f2392baad2
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactrix/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ma/mactrix/package.nix

diff --git a/pkgs/by-name/ma/mactrix/package.nix b/pkgs/by-name/ma/mactrix/package.nix
new file mode 100644
index 000000000000..40b058c815cf
--- /dev/null
+++ b/pkgs/by-name/ma/mactrix/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+  makeBinaryWrapper,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "mactrix";
+  version = "0.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/viktorstrate/mactrix/releases/download/v${version}/Mactrix.app.zip";
+    hash = "sha256-Y4ydihGSGKNXDatzW/cpJYS1lwjnkIdhVtdr+Y5eaa0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    unzip
+    makeBinaryWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -R Mactrix.app $out/Applications/
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/Mactrix.app/Contents/MacOS/Mactrix $out/bin/mactrix
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Native Matrix client for macOS";
+    longDescription = ''
+      A native macOS client for Matrix – an open protocol for decentralised, secure communications.
+
+      Mactrix is built with Apple's SwiftUI framework to provide seamless native integration with macOS.
+      It leverages the robust matrix-rust-sdk for stability and performance.
+    '';
+    homepage = "https://github.com/viktorstrate/mactrix";
+    changelog = "https://github.com/viktorstrate/mactrix/releases/tag/v${version}";
+    mainProgram = "mactrix";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ deadbaed ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
