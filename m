From: "Jacob Steenblik" <jacob@steenblik.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulsarr: init package at 0.19.7
Date: Thu, 15 Oct 2026 10:52:08 +0000
Message-ID: <574409.patch.0959d5720f8e@nixpkgs.nixlore.dev>
In-Reply-To: <574409@nixpkgs.nixlore.dev>
References: <574409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574409/commits/0959d5720f8e8064b67aebe6fcdac7221e5478e9
X-GitHub-Login: jblik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.1-Sol)
---
 pkgs/by-name/pu/pulsarr/package.nix | 123 ++++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulsarr/package.nix

diff --git a/pkgs/by-name/pu/pulsarr/package.nix b/pkgs/by-name/pu/pulsarr/package.nix
new file mode 100644
index 000000000000..b81193605fc7
--- /dev/null
+++ b/pkgs/by-name/pu/pulsarr/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  bun,
+  nodejs,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pulsarr";
+  version = "0.19.7";
+
+  src = fetchFromGitHub {
+    owner = "jamcalli";
+    repo = "Pulsarr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W/Sn3ehb+XYXGAg10aZxf+X9YQgeB0x73UKbdC2lhpw=";
+  };
+
+  nativeBuildInputs = [
+    bun
+    nodejs
+    makeWrapper
+    writableTmpDirAsHomeHook
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${finalAttrs.passthru.node_modules}/node_modules .
+    chmod -R u+w node_modules
+    patchShebangs --build node_modules
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bun run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/pulsarr
+    cp -R dist migrations packages package.json $out/lib/pulsarr/
+    cp -R ${finalAttrs.passthru.node_modules}/production/node_modules $out/lib/pulsarr/
+    install -Dm644 .env.example $out/share/pulsarr/.env.example
+    makeWrapper ${lib.getExe bun} $out/bin/pulsarr \
+      --run 'export dataDir="''${dataDir:-${
+        if stdenvNoCC.hostPlatform.isDarwin then "$HOME/.config/Pulsarr" else "$PWD/data"
+      }}"' \
+      --chdir "$out/lib/pulsarr" \
+      --run '${lib.getExe bun} run --bun migrations/migrate.ts' \
+      --add-flags 'run --bun dist/server.js'
+
+    runHook postInstall
+  '';
+
+  passthru.node_modules = stdenvNoCC.mkDerivation {
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    __structuredAttrs = true;
+    strictDeps = true;
+    dontConfigure = true;
+    dontFixup = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      bun install --frozen-lockfile --ignore-scripts --no-progress --cpu="*" --os="*"
+
+      mkdir production
+      cp package.json bun.lock production/
+      cp -R packages production/
+      bun install --cwd production --production --frozen-lockfile --ignore-scripts --no-progress --omit=peer --cpu="*" --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/production
+      cp -R node_modules $out/
+      cp -R production/node_modules $out/production/
+
+      runHook postInstall
+    '';
+
+    outputHash = "sha256-1i8p+LomLbw0yUBUxbPu7e0ZZZTKkTLj0ruDP79V/d8=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+  meta = {
+    description = "Plex watchlist tracker and notification center for the Arr stack";
+    homepage = "https://jamcalli.github.io/Pulsarr/";
+    changelog = "https://github.com/jamcalli/Pulsarr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.jblik ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "pulsarr";
+  };
+})
