From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pingvin-share-x: init at 1.22.3
Date: Sun, 25 Oct 2026 17:44:20 +0000
Message-ID: <578917.patch.e9a1c005f4f5@nixpkgs.nixlore.dev>
In-Reply-To: <578917@nixpkgs.nixlore.dev>
References: <578917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578917/commits/e9a1c005f4f576fd117938da065ce843e5c345a5
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pingvin Share X is a self-hosted file sharing platform, the maintained
fork of Pingvin Share, which was archived upstream and removed from
nixpkgs.

https://github.com/smp46/pingvin-share-x
https://github.com/smp46/pingvin-share-x/releases/tag/v1.22.3

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pi/pingvin-share-x/backend.nix  |  63 +++++++++++
 pkgs/by-name/pi/pingvin-share-x/frontend.nix |  40 +++++++
 pkgs/by-name/pi/pingvin-share-x/package.nix  | 113 +++++++++++++++++++
 3 files changed, 216 insertions(+)
 create mode 100644 pkgs/by-name/pi/pingvin-share-x/backend.nix
 create mode 100644 pkgs/by-name/pi/pingvin-share-x/frontend.nix
 create mode 100644 pkgs/by-name/pi/pingvin-share-x/package.nix

diff --git a/pkgs/by-name/pi/pingvin-share-x/backend.nix b/pkgs/by-name/pi/pingvin-share-x/backend.nix
new file mode 100644
index 000000000000..a193e1463584
--- /dev/null
+++ b/pkgs/by-name/pi/pingvin-share-x/backend.nix
@@ -0,0 +1,63 @@
+{
+  buildNpmPackage,
+  prisma-engines_6,
+  python3,
+  src,
+  version,
+  meta,
+  nodejs,
+  imagesDir,
+}:
+
+buildNpmPackage {
+  pname = "pingvin-share-x-backend";
+  inherit src version nodejs;
+
+  sourceRoot = "${src.name}/backend";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-waAY3mN5QZfJwqN3+ukjeaQhQDRLBwalwrsQacuIRcA=";
+
+  postPatch = ''
+    # Upstream always binds to all interfaces.
+    substituteInPlace src/main.ts \
+      --replace-fail 'process.env.PORT || "8080"),' 'process.env.PORT || "8080"), process.env.BACKEND_HOST,'
+    substituteInPlace src/config/logo.service.ts \
+      --replace-fail '"../frontend/public/img"' '"${imagesDir}"'
+  '';
+
+  nativeBuildInputs = [
+    prisma-engines_6
+    python3
+  ];
+
+  env = {
+    CHECKPOINT_DISABLE = "1";
+    PRISMA_ENGINES_CHECKSUM_IGNORE_MISSING = "1";
+  };
+
+  preBuild = ''
+    npx prisma generate
+  '';
+
+  postBuild = ''
+    npx tsc prisma/seed/config.seed.ts --outDir dist/prisma/seed --rootDir prisma/seed
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --omit=dev --no-audit --no-fund
+    rm -rf node_modules/@img/*musl*
+    mkdir -p $out
+    cp -r dist node_modules package.json prisma $out/
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    description = "Backend of Pingvin Share X";
+  };
+}
diff --git a/pkgs/by-name/pi/pingvin-share-x/frontend.nix b/pkgs/by-name/pi/pingvin-share-x/frontend.nix
new file mode 100644
index 000000000000..1a1e57aa5f87
--- /dev/null
+++ b/pkgs/by-name/pi/pingvin-share-x/frontend.nix
@@ -0,0 +1,40 @@
+{
+  buildNpmPackage,
+  src,
+  version,
+  meta,
+  nodejs,
+  imagesDir,
+}:
+
+buildNpmPackage {
+  pname = "pingvin-share-x-frontend";
+  inherit src version nodejs;
+
+  sourceRoot = "${src.name}/frontend";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-S20834EftT5we8ugTW9P16G3s8JtaqcZdhvgPoReheQ=";
+
+  env.NEXT_TELEMETRY_DISABLED = "1";
+
+  # Keep the bundled images for the service to seed imagesDir with, and serve
+  # /img from the mutable imagesDir so uploaded logos show up.
+  installPhase = ''
+    runHook preInstall
+
+    cp -r .next/standalone $out
+    cp -r .next/static $out/.next/static
+    cp -r public $out/public
+    mv $out/public/img $out/img
+    ln -s ${imagesDir} $out/public/img
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    description = "Frontend of Pingvin Share X";
+  };
+}
diff --git a/pkgs/by-name/pi/pingvin-share-x/package.nix b/pkgs/by-name/pi/pingvin-share-x/package.nix
new file mode 100644
index 000000000000..19c696c54878
--- /dev/null
+++ b/pkgs/by-name/pi/pingvin-share-x/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nixosTests,
+  nix-update-script,
+  nodejs,
+  openssl,
+  prisma-engines_6,
+  prisma_6,
+}:
+
+let
+  engineEnv = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ openssl ])
+    "--set-default"
+    "PRISMA_QUERY_ENGINE_LIBRARY"
+    "${prisma-engines_6}/lib/libquery_engine.node"
+  ];
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pingvin-share-x";
+  version = "1.22.3";
+
+  src = fetchFromGitHub {
+    owner = "smp46";
+    repo = "pingvin-share-x";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xtsI9Ow7K/9pXEZdvBICF5aWAa+Hh7VfNUTwejz4Xno=";
+  };
+
+  dontUnpack = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/pingvin-share-x
+    ln -s ${finalAttrs.passthru.backend} $out/share/pingvin-share-x/backend
+    ln -s ${finalAttrs.passthru.frontend} $out/share/pingvin-share-x/frontend
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/pingvin-share-x-frontend \
+      --add-flags ${finalAttrs.passthru.frontend}/server.js \
+      --set-default NODE_ENV production \
+      --set-default NEXT_TELEMETRY_DISABLED 1
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/pingvin-share-x-backend \
+      --add-flags ${finalAttrs.passthru.backend}/dist/src/main.js \
+      --set-default NODE_ENV production \
+      ${lib.escapeShellArgs engineEnv}
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/pingvin-share-x-seed \
+      --add-flags ${finalAttrs.passthru.backend}/dist/prisma/seed/config.seed.js \
+      ${lib.escapeShellArgs engineEnv}
+
+    makeWrapper ${lib.getExe prisma_6} $out/bin/pingvin-share-x-migrate \
+      --add-flags "migrate deploy --schema ${finalAttrs.passthru.backend}/prisma/schema.prisma" \
+      --set-default CHECKPOINT_DISABLE 1 \
+      --set-default PRISMA_HIDE_UPDATE_MESSAGE 1 \
+      ${lib.escapeShellArgs engineEnv}
+
+    runHook postInstall
+  '';
+
+  passthru =
+    let
+      args = {
+        inherit (finalAttrs) src version;
+        meta = removeAttrs finalAttrs.meta [ "mainProgram" ];
+        inherit (finalAttrs.passthru) imagesDir;
+        inherit nodejs;
+      };
+    in
+    {
+      # The backend writes uploaded logos here and the frontend serves /img from it.
+      imagesDir = "/var/lib/pingvin-share-x/images";
+      backend = callPackage ./backend.nix args;
+      frontend = callPackage ./frontend.nix args;
+      tests = { inherit (nixosTests) pingvin-share-x; };
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "backend"
+          "--subpackage"
+          "frontend"
+        ];
+      };
+    };
+
+  meta = {
+    description = "Self-hosted file sharing platform, maintained fork of Pingvin Share";
+    homepage = "https://github.com/smp46/pingvin-share-x";
+    changelog = "https://github.com/smp46/pingvin-share-x/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ znaniye ];
+    mainProgram = "pingvin-share-x-backend";
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      # prebuilt sharp/libvips binaries from npm
+      binaryNativeCode
+    ];
+  };
+})
