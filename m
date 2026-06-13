From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bookorbit: init at 2.8.1
Date: Sat, 13 Jun 2026 13:43:41 +0000
Message-ID: <531375.patch.c0387072da5a@nixpkgs.nixlore.dev>
In-Reply-To: <531375@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375/commits/c0387072da5a5caf4f772217c4e2674a09929948
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookorbit/package.nix | 100 ++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/bo/bookorbit/package.nix

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
new file mode 100644
index 000000000000..c6a4e21767da
--- /dev/null
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  nodejs,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  ffmpeg,
+  makeWrapper,
+}:
+let
+  pnpm = pnpm_11;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bookorbit";
+  version = "2.8.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "bookorbit";
+    repo = "bookorbit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Un30txjsp+sdEPX9DTQ4f0ht7klDhbDptizUzQMP5AA=";
+  };
+
+  pnpmWorkspaces = [
+    "client..."
+    "server..."
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-y/cdgAjv8ZWlF4IikKb0pPqrlakMfTo9nY1Bb9AnxlM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm
+    pnpmConfigHook
+    ffmpeg
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter client run build-only
+    pnpm --filter server run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    pnpm --filter server \
+         --config.inject-workspace-packages=true \
+         --prod \
+         deploy $out/lib
+
+    cp -r client/dist $out/lib/public
+    cp -r server/src/db/migrations $out/lib/migrations
+    cp -r koreader-plugin $out/lib/koreader-plugin
+
+    makeWrapper ${nodejs}/bin/node $out/bin/bookorbit \
+      --run "cd $out/lib" \
+      --set NODE_ENV production \
+      --set APP_VERSION ${finalAttrs.version} \
+      --add-flags "$out/lib/dist/main.js"
+
+    makeWrapper ${nodejs}/bin/node $out/bin/bookorbit-migrate \
+      --set NODE_ENV production \
+      --add-flags "$out/lib/dist/scripts/migrate.js"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "BookOrbit, self-hosted library management and reading platform for ebooks, PDFs, audiobooks, and comics.";
+    homepage = "https://github.com/bookorbit/bookorbit";
+    changelog = "https://github.com/bookorbit/bookorbit/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ iv-nn ];
+    mainProgram = "bookorbit";
+    platforms = lib.platforms.all;
+  };
+})
