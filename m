From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qoder-cn-cli: init at 1.1.65
Date: Thu, 01 Oct 2026 10:51:43 +0000
Message-ID: <568981.patch.0419c50c4021@nixpkgs.nixlore.dev>
In-Reply-To: <568981@nixpkgs.nixlore.dev>
References: <568981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568981/commits/0419c50c402144a4ac786bfaf468544ce1af3ff6
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qoder-cli-cn/manifest.json |  93 ++++++++++++++++++
 pkgs/by-name/qo/qoder-cli-cn/package.nix   | 108 +++++++++++++++++++++
 pkgs/by-name/qo/qoder-cli-cn/update.sh     |  10 ++
 3 files changed, 211 insertions(+)
 create mode 100644 pkgs/by-name/qo/qoder-cli-cn/manifest.json
 create mode 100644 pkgs/by-name/qo/qoder-cli-cn/package.nix
 create mode 100755 pkgs/by-name/qo/qoder-cli-cn/update.sh

diff --git a/pkgs/by-name/qo/qoder-cli-cn/manifest.json b/pkgs/by-name/qo/qoder-cli-cn/manifest.json
new file mode 100644
index 000000000000..64a032ffdf31
--- /dev/null
+++ b/pkgs/by-name/qo/qoder-cli-cn/manifest.json
@@ -0,0 +1,93 @@
+{
+  "latest": "1.1.65",
+  "published_at": "2026-09-30T11:08:42.735Z",
+  "files": [
+    {
+      "os": "darwin",
+      "arch": "arm64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-darwin-arm64.tar.gz",
+      "sha256": "04fcedb15acbd59577f595377ab38176c6c42e34f4f9e6a0dd9dcdea588a26f8"
+    },
+    {
+      "os": "darwin",
+      "arch": "amd64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-darwin-x64.tar.gz",
+      "sha256": "5327efcdd82e637387bcdbd237b9a9c5cc24c7976b5d5eedde8cfa85400fc9ec"
+    },
+    {
+      "os": "linux",
+      "arch": "arm64-musl",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-linux-arm64-musl.tar.gz",
+      "sha256": "2b80faa6fab27ab0d8b1fa30681781f4e996025f668ed036d41a4dc8eceb40c8"
+    },
+    {
+      "os": "linux",
+      "arch": "arm64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-linux-arm64.tar.gz",
+      "sha256": "c08c9b9763984cdfae5ac0e08f833a8f2856eaaebcbd02def21d36ca048610a5"
+    },
+    {
+      "os": "linux",
+      "arch": "amd64-baseline",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-linux-x64-baseline.tar.gz",
+      "sha256": "7b28022b3eac5dfd66e4cad78767f91c985ae071a149329042bc21890a4a4876"
+    },
+    {
+      "os": "linux",
+      "arch": "amd64-musl",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-linux-x64-musl.tar.gz",
+      "sha256": "9eee0104627302d8937a5763c5c6caa978427a71496457923df337732449a4af"
+    },
+    {
+      "os": "linux",
+      "arch": "amd64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-linux-x64.tar.gz",
+      "sha256": "a316b656ddee84fc161540ac5aeeef5b292f01be3b773f24d3e122f251079d79"
+    },
+    {
+      "os": "openharmony",
+      "arch": "arm64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-openharmony-arm64.tar.gz",
+      "sha256": "104c2afe6da8458e6c75bbab97a75ca4c6b03e30063424f5aed2f7a51d3db886"
+    },
+    {
+      "os": "windows",
+      "arch": "arm64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-windows-arm64.zip",
+      "sha256": "12951b9c93eb985df6504def5b6875d664977b1baf8236edb42d1240889a0496",
+      "runtime": "bun",
+      "variant": "standard",
+      "min_windows_build": 17763
+    },
+    {
+      "os": "windows",
+      "arch": "amd64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-windows-x64-legacy.zip",
+      "sha256": "b46719be6f73cea814952ec882f2d2515e35450d8166180637ceb6f4fc5ebedd",
+      "runtime": "node-sea",
+      "variant": "legacy"
+    },
+    {
+      "os": "windows",
+      "arch": "amd64",
+      "url": "https://static.qoder.com.cn/qoder-cli-cn/releases/1.1.65/qoderclicn-windows-x64.zip",
+      "sha256": "e565c71e35d9419c1715a6a1bb49cc719c9615cd25224f85b1af39b2b2c5e642",
+      "runtime": "bun",
+      "variant": "standard",
+      "min_windows_build": 17763
+    }
+  ],
+  "rollback_versions": [
+    "1.1.64",
+    "1.1.63",
+    "1.1.62",
+    "1.1.61",
+    "1.1.60",
+    "1.1.59",
+    "1.1.58",
+    "1.1.57",
+    "1.1.56",
+    "1.1.55",
+    "1.0.45"
+  ]
+}
diff --git a/pkgs/by-name/qo/qoder-cli-cn/package.nix b/pkgs/by-name/qo/qoder-cli-cn/package.nix
new file mode 100644
index 000000000000..2cd804bff769
--- /dev/null
+++ b/pkgs/by-name/qo/qoder-cli-cn/package.nix
@@ -0,0 +1,108 @@
+# NOTE: Use the following command to update the package
+# ```sh
+# nix-shell maintainers/scripts/update.nix --arg commit true --arg predicate '(path: pkg: builtins.elem path [["qoder-cli-cn"]])'
+# ```
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  cctools,
+  darwin,
+  rcodesign,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  manifest ? lib.importJSON ./manifest.json,
+}:
+let
+  # Upstream ships one tarball per os/arch pair, listed in its release manifest.
+  # The plain `amd64` Linux build requires AVX2 and other CPU features, so use
+  # the baseline build to keep x86_64-linux working on every supported CPU.
+  upstreamPlatform =
+    {
+      x86_64-linux = {
+        os = "linux";
+        arch = "amd64-baseline";
+      };
+      aarch64-linux = {
+        os = "linux";
+        arch = "arm64";
+      };
+      x86_64-darwin = {
+        os = "darwin";
+        arch = "amd64";
+      };
+      aarch64-darwin = {
+        os = "darwin";
+        arch = "arm64";
+      };
+    }
+    .${stdenvNoCC.hostPlatform.system};
+
+  manifestEntry =
+    lib.findFirst (file: file.os == upstreamPlatform.os && file.arch == upstreamPlatform.arch)
+      (throw "qoder-cli-cn ${manifest.latest} has no ${upstreamPlatform.os}/${upstreamPlatform.arch} release")
+      manifest.files;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "qoder-cli-cn";
+  version = manifest.latest;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    inherit (manifestEntry) url sha256;
+  };
+
+  sourceRoot = ".";
+
+  dontStrip = true;
+
+  nativeBuildInputs =
+    lib.optionals stdenvNoCC.hostPlatform.isElf [ autoPatchelfHook ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      cctools
+      darwin.ICU
+      rcodesign
+    ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 qoderclicn -t $out/bin
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+    '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' $out/bin/qoderclicn \
+      -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
+    '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed $out/bin/qoderclicn
+  '';
+
+  doInstallCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Agentic coding tool that lives in your terminal";
+    homepage = "https://qoder.com.cn";
+    downloadPage = "https://qoder.com.cn/install";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    maintainers = with lib.maintainers; [ Freed-Wu ];
+    mainProgram = "qoderclicn";
+  };
+})
diff --git a/pkgs/by-name/qo/qoder-cli-cn/update.sh b/pkgs/by-name/qo/qoder-cli-cn/update.sh
new file mode 100755
index 000000000000..f253ab86d374
--- /dev/null
+++ b/pkgs/by-name/qo/qoder-cli-cn/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix
+#!nix shell --ignore-environment .#cacert .#coreutils .#curl .#bash --command bash
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+# The `latest` channel manifest lists every published platform build together
+# with its checksum, which is what package.nix reads.
+curl -fsSL "https://static.qoder.com.cn/qoder-cli-cn/channels/manifest.json" --output manifest.json
