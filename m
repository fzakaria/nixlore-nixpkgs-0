From: "imsugeno" <g.tokyo.kazusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode-extensions.jetbrains.kotlin: init at 261.13587.0
Date: Sun, 15 Feb 2026 09:39:23 +0000
Message-ID: <490614.patch.6303bf107522@nixpkgs.nixlore.dev>
In-Reply-To: <490614@nixpkgs.nixlore.dev>
References: <490614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490614/commits/6303bf1075227a906f13c3f35441db94db43f502
X-GitHub-Login: imsugeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Official Kotlin Language Server extension for VSCode from JetBrains.

The extension is downloaded as a platform-specific VSIX from JetBrains'
CDN. The bundled JRE is removed and replaced with nixpkgs openjdk21 via
the kotlinLSP.jrePathToRunLsp setting. The server JARs and native
binaries from the VSIX are kept as-is, matching the classpath layout
expected by extension.js (server/lib/*).

Supports x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin.
---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../extensions/jetbrains.kotlin/default.nix   | 76 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c809930bc583..466db6d8914e 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2499,6 +2499,8 @@ let
         };
       };
 
+      jetbrains.kotlin = callPackage ./jetbrains.kotlin { };
+
       jetmartin.bats = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "bats";
diff --git a/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix b/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix
new file mode 100644
index 000000000000..f88c310df9f4
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  vscode-utils,
+  jq,
+  moreutils,
+  openjdk21,
+}:
+
+let
+  version = "261.13587.0";
+
+  sources = {
+    "x86_64-linux" = {
+      platform = "linux-x64";
+      hash = "sha256-awQsgq1njVvdaF4RX4tEMa+LXi4MRd3MWlc424ePX7w=";
+    };
+    "aarch64-linux" = {
+      platform = "linux-aarch64";
+      hash = "sha256-3b1ewCH3rCkAH2hqJKwcUgJ3VPQzoVBNKl9Br6PiChA=";
+    };
+    "x86_64-darwin" = {
+      platform = "mac-x64";
+      hash = "sha256-Ziwu7roFZmWMXIJX5fGP4eMsRYhJ6AnchCZZ/zpZaPY=";
+    };
+    "aarch64-darwin" = {
+      platform = "mac-aarch64";
+      hash = "sha256-PheDfIJ9Eya5BQck84x43VDImi7yRleW84Eebcsfma0=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+vscode-utils.buildVscodeExtension {
+  pname = "kotlin";
+  inherit version;
+  src = fetchurl {
+    url = "https://download-cdn.jetbrains.com/kotlin-lsp/${version}/kotlin-lsp-${version}-${source.platform}.vsix";
+    inherit (source) hash;
+  };
+  vscodeExtPublisher = "JetBrains";
+  vscodeExtName = "kotlin";
+  vscodeExtUniqueId = "JetBrains.kotlin";
+
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+
+  postInstall = ''
+    cd "$out/$installPrefix"
+    jq '.contributes.configuration |= map(
+      if .properties."kotlinLSP.jrePathToRunLsp" then
+        .properties."kotlinLSP.jrePathToRunLsp".default = "${openjdk21}"
+      else . end
+    )' package.json | sponge package.json
+
+    # Remove bundled JRE (using nixpkgs openjdk21 instead)
+    rm -rf server/jre
+  '';
+
+  meta = {
+    description = "Official Kotlin Language Server extension for VSCode from JetBrains";
+    homepage = "https://github.com/Kotlin/kotlin-lsp";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    platforms = builtins.attrNames sources;
+    maintainers = with lib.maintainers; [ imsugeno ];
+  };
+}
