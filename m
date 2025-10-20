From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccusage: init at 18.0.11
Date: Mon, 20 Oct 2025 15:39:11 +0000
Message-ID: <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892/commits/8ea8d55e476e85b1051523c73020956936b03fbc
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../cc/ccusage/no-runtime-download.patch      | 246 ++++++++++++++++++
 pkgs/by-name/cc/ccusage/package.nix           | 108 ++++++++
 2 files changed, 354 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccusage/no-runtime-download.patch
 create mode 100644 pkgs/by-name/cc/ccusage/package.nix

diff --git a/pkgs/by-name/cc/ccusage/no-runtime-download.patch b/pkgs/by-name/cc/ccusage/no-runtime-download.patch
new file mode 100644
index 000000000000..b23bc55a5006
--- /dev/null
+++ b/pkgs/by-name/cc/ccusage/no-runtime-download.patch
@@ -0,0 +1,246 @@
+Stop pnpm 10.21+ from auto-downloading its own bun and node binaries
+via engines.runtime.
+
+With `"onFail": "download"`, pnpm injects them as managed runtime:
+dependencies and the resulting platform-specific binaries break inside
+the Nix build sandbox. Removing the onFail field makes pnpm skip the
+injection. The matching runtime: entries are also dropped from
+pnpm-lock.yaml so --frozen-lockfile stays consistent.
+
+This makes pnpmDeps platform-independent so a single hash suffices
+across systems.
+
+--- a/package.json
++++ b/package.json
+@@ -13,12 +13,10 @@
+ 			{
+ 				"name": "node",
+-				"version": "^24.13.0",
+-				"onFail": "download"
++				"version": "^24.13.0"
+ 			},
+ 			{
+ 				"name": "bun",
+-				"version": "^1.3.9",
+-				"onFail": "download"
++				"version": "^1.3.9"
+ 			}
+ 		]
+ 	},
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -182,13 +182,6 @@
+ importers:
+
+   .:
+-    dependencies:
+-      bun:
+-        specifier: runtime:^1.3.9
+-        version: runtime:1.3.9
+-      node:
+-        specifier: runtime:^24.13.0
+-        version: runtime:24.13.1
+     devDependencies:
+       '@gunshi/docs':
+         specifier: catalog:llm-docs
+@@ -2591,85 +2584,6 @@
+
+   bun-types@1.3.5:
+     resolution: {integrity: sha512-inmAYe2PFLs0SUbFOWSVD24sg1jFlMPxOjOSSCYqUgn4Hsc3rDc7dFvfVYjFPNHtov6kgUeulV4SxbuIV/stPw==}
+-
+-  bun@runtime:1.3.9:
+-    resolution:
+-      type: variations
+-      variants:
+-        - resolution:
+-            archive: zip
+-            bin: bun
+-            integrity: sha256-zeak7fGc9kkJFY+lpGShICb9fw15pKlQwQzwrwQmbYU=
+-            prefix: bun-darwin-aarch64
+-            type: binary
+-            url: https://github.com/oven-sh/bun/releases/download/bun-v1.3.9/bun-darwin-aarch64.zip
+-          targets:
+-            - cpu: arm64
+-              os: darwin
+-        - resolution:
+-            archive: zip
+-            bin: bun
+-            integrity: sha256-WI9KSHQLmgw2agD4eIEKs6teZzTSm3w8vdlIS3SgB94=
+-            prefix: bun-darwin-x64
+-            type: binary
+-            url: https://github.com/oven-sh/bun/releases/download/bun-v1.3.9/bun-darwin-x64.zip
+-          targets:
+-            - cpu: x64
+-              os: darwin
+-        - resolution:
+-            archive: zip
+-            bin: bun
+-            integrity: sha256-QS6bJzLRSMsSenU9Y4mbAzPE9PG9jd55MW7Pt+8XAnA=
+-            prefix: bun-linux-aarch64-musl
+-            type: binary
+-            url: https://github.com/oven-sh/bun/releases/download/bun-v1.3.9/bun-linux-aarch64-musl.zip
+-          targets:
+-            - cpu: arm64
+-              os: linux
+-              libc: musl
+-        - resolution:
+-            archive: zip
+-            bin: bun
+-            integrity: sha256-osKGK8wf0cCzqNzcjH77XirNhx6yDtLxdheITt6ByEQ=
+-            prefix: bun-linux-aarch64
+-            type: binary
+-            url: https://github.com/oven-sh/bun/releases/download/bun-v1.3.9/bun-linux-aarch64.zip
+-          targets:
+-            - cpu: arm64
+-              os: linux
+-        - resolution:
+-            archive: zip
+-            bin: bun
+-            integrity: sha256-BLcYQxiTdiPTF95rJegr73v1zOCyQVAcXQSZUTIBxy0=
+-            prefix: bun-linux-x64-musl
+-            type: binary
+-            url: https://github.com/oven-sh/bun/releases/download/bun-v1.3.9/bun-linux-x64-musl.zip
+-          targets:
+-            - cpu: x64
+-              os: linux
+-              libc: musl
+-        - resolution:
+-            archive: zip
+-            bin: bun
+-            integrity: sha256-RoDoDkTjKqcYVgzq6F0i7Pvy77jzZBeC415Lfv1loao=
+-            prefix: bun-linux-x64
+-            type: binary
+-            url: https://github.com/oven-sh/bun/releases/download/bun-v1.3.9/bun-linux-x64.zip
+-          targets:
+-            - cpu: x64
+-              os: linux
+-        - resolution:
+-            archive: zip
+-            bin: bun.exe
+-            integrity: sha256-9MHPNUn2r5htxlNcQLR4X/Gn54BeWWN+xFD8Ea2wyHQ=
+-            prefix: bun-windows-x64
+-            type: binary
+-            url: https://github.com/oven-sh/bun/releases/download/bun-v1.3.9/bun-windows-x64.zip
+-          targets:
+-            - cpu: x64
+-              os: win32
+-    version: 1.3.9
+-    hasBin: true
+
+   bundle-name@4.1.0:
+     resolution: {integrity: sha512-tjwM5exMg6BGRI+kNmTntNsvdZS1X8BFYS6tnJ2hdH0kVxM6/eVZ2xy+FqStSWvYmtfFMDLIxurorHwDKfDz5Q==}
+@@ -4219,96 +4133,6 @@
+
+   node-releases@2.0.21:
+     resolution: {integrity: sha512-5b0pgg78U3hwXkCM8Z9b2FJdPZlr9Psr9V2gQPESdGHqbntyFJKFW4r5TeWGFzafGY3hzs1JC62VEQMbl1JFkw==}
+-
+-  node@runtime:24.13.1:
+-    resolution:
+-      type: variations
+-      variants:
+-        - resolution:
+-            archive: tarball
+-            bin: bin/node
+-            integrity: sha256-iuBmSe6dptnq29KhoLCRw7k8eMkbam7ImQmZOrW64q4=
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-aix-ppc64.tar.gz
+-          targets:
+-            - cpu: ppc64
+-              os: aix
+-        - resolution:
+-            archive: tarball
+-            bin: bin/node
+-            integrity: sha256-jAOdWfL+xhleQoGtWw0CualAiXtN97hJxvtIvmeHu6Y=
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-darwin-arm64.tar.gz
+-          targets:
+-            - cpu: arm64
+-              os: darwin
+-        - resolution:
+-            archive: tarball
+-            bin: bin/node
+-            integrity: sha256-Un8FeNmBLn36IlEhvaCxVGpqDktfVWKV/IKZwnLeX78=
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-darwin-x64.tar.gz
+-          targets:
+-            - cpu: x64
+-              os: darwin
+-        - resolution:
+-            archive: tarball
+-            bin: bin/node
+-            integrity: sha256-SHNFnXybKP6qHw+t6bucgctwJnCZH/gKUdgFMlxeNFY=
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-linux-arm64.tar.gz
+-          targets:
+-            - cpu: arm64
+-              os: linux
+-        - resolution:
+-            archive: tarball
+-            bin: bin/node
+-            integrity: sha256-2oagoEtiLKvAyd6DYW6pN8HYoFqOr/iJVb3Bx+Ds7R0=
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-linux-ppc64le.tar.gz
+-          targets:
+-            - cpu: ppc64le
+-              os: linux
+-        - resolution:
+-            archive: tarball
+-            bin: bin/node
+-            integrity: sha256-1F5eM3qNN7VX11v6pPhU8yWIwqz5df98OeT9k64h1jA=
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-linux-s390x.tar.gz
+-          targets:
+-            - cpu: s390x
+-              os: linux
+-        - resolution:
+-            archive: tarball
+-            bin: bin/node
+-            integrity: sha256-etKPsXKpqwWT+GwaOeXCaNDY/D1ssBZ/RVtWVaem4v0=
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-linux-x64.tar.gz
+-          targets:
+-            - cpu: x64
+-              os: linux
+-        - resolution:
+-            archive: zip
+-            bin: node.exe
+-            integrity: sha256-DNKe62TzxknbLEyGh3nKJ39aTEnibGnlko0B/grgbag=
+-            prefix: node-v24.13.1-win-arm64
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-win-arm64.zip
+-          targets:
+-            - cpu: arm64
+-              os: win32
+-        - resolution:
+-            archive: zip
+-            bin: node.exe
+-            integrity: sha256-+6V3xLuH3wTVTdh7vapaInLx+Zoqy/kVLhqRuLXwsnk=
+-            prefix: node-v24.13.1-win-x64
+-            type: binary
+-            url: https://nodejs.org/download/release/v24.13.1/node-v24.13.1-win-x64.zip
+-          targets:
+-            - cpu: x64
+-              os: win32
+-    version: 24.13.1
+-    hasBin: true
+
+   nopt@5.0.0:
+     resolution: {integrity: sha512-Tbj67rffqceeLpcRXrT7vKAN8CwfPeIBgM7E6iBkmKLV7bEMwpGgYLGv0jACUsECaa/vuxP0IjEont6umdMgtQ==}
+@@ -7147,8 +6971,6 @@
+   bun-types@1.3.5:
+     dependencies:
+       '@types/node': 24.5.1
+-
+-  bun@runtime:1.3.9: {}
+
+   bundle-name@4.1.0:
+     dependencies:
+@@ -9068,8 +8890,6 @@
+     optional: true
+
+   node-releases@2.0.21: {}
+-
+-  node@runtime:24.13.1: {}
+
+   nopt@5.0.0:
+     dependencies:
diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
new file mode 100644
index 000000000000..effa96419b5f
--- /dev/null
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nodejs_24,
+  pnpm_10,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+  nix-update-script,
+}:
+
+let
+  pnpm = pnpm_10.override { nodejs = nodejs_24; };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ccusage";
+  version = "18.0.11";
+
+  src = fetchFromGitHub {
+    owner = "ryoppippi";
+    repo = "ccusage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EzHFKZVq0okgRumxn6+4rfxDtz0jY6FBoO9eyrGX4ys=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Permit loopback networking inside the darwin Nix sandbox so unplugin-macros can run during the build
+  __darwinAllowLocalNetworking = true;
+
+  nativeBuildInputs = [
+    nodejs_24
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildInputs = [
+    nodejs_24
+  ];
+
+  pnpmWorkspaces = [
+    "ccusage"
+    "@ccusage/terminal"
+    "@ccusage/internal"
+  ];
+
+  # Workaround for a bug in pnpm-config-hook.sh: under __structuredAttrs
+  # the hook expands $pnpmWorkspaces unquoted and only iterates its first
+  # element, so only --filter=<first workspace> is added. Build the full
+  # filter list here so all workspaces get installed. Remove once the
+  # hook handles structuredAttrs properly.
+  pnpmInstallFlags = map (ws: "--filter=${ws}") finalAttrs.pnpmWorkspaces;
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-nxrIaSnALwUHTPx8p65Mp6MpSZzINVvbefgsBaz/cTQ=";
+  };
+
+  patches = [ ./no-runtime-download.patch ];
+
+  postPatch = ''
+    # Skip generate:schema because:
+    # - config-schema.json already exists in source
+    # - generate:schema uses git commands, but fetchFromGitHub doesn't include .git directory
+    substituteInPlace apps/ccusage/package.json \
+      --replace-fail '"build": "pnpm run generate:schema && tsdown"' '"build": "tsdown"'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run --filter ccusage... build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib/ccusage}
+    cp -r apps/ccusage/dist $out/lib/ccusage/
+
+    ln -s $out/lib/ccusage/dist/index.js $out/bin/ccusage
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for analyzing Claude Code usage from local JSONL files";
+    homepage = "https://ccusage.com";
+    changelog = "https://github.com/ryoppippi/ccusage/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.cohei ];
+    mainProgram = "ccusage";
+  };
+})
