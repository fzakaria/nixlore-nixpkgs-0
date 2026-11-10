From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-quick: init at 1.2.4308
Date: Tue, 10 Nov 2026 14:27:48 +0000
Message-ID: <586148.patch.db1d295b0c7d@nixpkgs.nixlore.dev>
In-Reply-To: <586148@nixpkgs.nixlore.dev>
References: <586148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586148/commits/db1d295b0c7d760be692e06966de7832976bea4e
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent (Claude Opus 5.5)
---
 pkgs/by-name/am/amazon-quick/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/am/amazon-quick/package.nix

diff --git a/pkgs/by-name/am/amazon-quick/package.nix b/pkgs/by-name/am/amazon-quick/package.nix
new file mode 100644
index 000000000000..cdeb5b4e3f00
--- /dev/null
+++ b/pkgs/by-name/am/amazon-quick/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  writeShellScript,
+  curl,
+  gnused,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "amazon-quick";
+  version = "1.2.4308";
+
+  src = fetchurl {
+    url = "https://desktop.downloads.quick.aws.com/darwin/arm64/quick-external-cloud/Amazon%20Quick-${finalAttrs.version}-arm64-mac.zip";
+    hash = "sha512-qxc7JLOAEmWpaYxAPUVxto4EedfB/QMxeJ4zyXDTv8Q/DzQ1tZzxsvuU9AGi+p4sfTfU/vCMXNyIx1fkHLrglA==";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = "Amazon Quick.app";
+
+  dontBuild = true;
+  # Preserve the upstream code signature
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Amazon Quick.app"
+    cp -R . "$out/Applications/Amazon Quick.app"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeShellScript "update-amazon-quick" ''
+    set -euo pipefail
+    manifest=$(${lib.getExe curl} -fsSL https://desktop.downloads.quick.aws.com/darwin/arm64/quick-external-cloud-mac.yml)
+    version=$(${lib.getExe gnused} -n 's/^version: *//p' <<< "$manifest")
+    hash=$(${lib.getExe gnused} -n 's/^sha512: *//p' <<< "$manifest")
+    ${lib.getExe' common-updater-scripts "update-source-version"} amazon-quick "$version" "sha512-$hash"
+  '';
+
+  meta = {
+    description = "Desktop app for Amazon Quick, the AWS agentic AI workspace";
+    homepage = "https://aws.amazon.com/quick/desktop/";
+    downloadPage = "https://docs.aws.amazon.com/quick/latest/userguide/getting-started-desktop.html";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ tembleking ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
