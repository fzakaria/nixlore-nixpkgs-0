From: "jigsaw" <takaya.kobayashi@plaid.co.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codatum-cli: init at 0.52.0
Date: Tue, 10 Nov 2026 05:24:36 +0000
Message-ID: <585923.patch.df047a984711@nixpkgs.nixlore.dev>
In-Reply-To: <585923@nixpkgs.nixlore.dev>
References: <585923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585923/commits/df047a984711b376e9e424d3642e09e5b21fd3e0
X-GitHub-Login: e-jigsaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (OpenAI gpt-6-astra)
---
 pkgs/by-name/co/codatum-cli/package.nix | 78 +++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/co/codatum-cli/package.nix

diff --git a/pkgs/by-name/co/codatum-cli/package.nix b/pkgs/by-name/co/codatum-cli/package.nix
new file mode 100644
index 000000000000..d285047956a7
--- /dev/null
+++ b/pkgs/by-name/co/codatum-cli/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "codatum-cli";
+  version = "0.52.0";
+
+  src =
+    let
+      platform =
+        {
+          aarch64-darwin = {
+            name = "darwin-arm64";
+            hash = "sha256-rdpHjLlc/dJ72fFeE8Gy/Y2yvJZD87nYh+nrDLPkdjw=";
+          };
+          aarch64-linux = {
+            name = "linux-arm64";
+            hash = "sha256-bkBtcnGQBoeZGgX3leZ0BBK0OM0M/DhKHECXeseZh0k=";
+          };
+          x86_64-linux = {
+            name = "linux-x64";
+            hash = "sha256-IoG8Lr53KaHYgo0EPuwEDsYjx/31QlLQtPx/VNkFwK8=";
+          };
+        }
+        .${stdenvNoCC.hostPlatform.system};
+    in
+    fetchurl {
+      url = "https://cli-dist.codatum.com/bin/v${finalAttrs.version}/cdm-${platform.name}.tar.gz";
+      inherit (platform) hash;
+    };
+
+  sourceRoot = ".";
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontConfigure = true;
+  dontBuild = true;
+  # Preserve the executable's embedded payload and upstream signature.
+  dontStrip = true;
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 cdm $out/bin/cdm
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  meta = {
+    description = "Command-line interface for Codatum notebooks and data analysis";
+    homepage = "https://codatum.jp/cli";
+    changelog = "https://cli-docs.codatum.com/cli/changelog";
+    # No CLI-specific license is distributed with the upstream binary.
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "cdm";
+    maintainers = [ lib.maintainers.e-jigsaw ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
