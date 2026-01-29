From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] papra: init at 26.2.2
Date: Thu, 29 Jan 2026 20:55:35 +0000
Message-ID: <485134.patch.189afacd24af@nixpkgs.nixlore.dev>
In-Reply-To: <485134@nixpkgs.nixlore.dev>
References: <485134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485134/commits/189afacd24afc35ab8e9ce821a7b512be6d912e9
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: bitbloxhub <45184892+bitbloxhub@users.noreply.github.com>
Co-Authored-By: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pa/papra/package.nix | 101 ++++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/pa/papra/package.nix

diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
new file mode 100644
index 000000000000..2853e4f2cf82
--- /dev/null
+++ b/pkgs/by-name/pa/papra/package.nix
@@ -0,0 +1,101 @@
+{
+  makeBinaryWrapper,
+  nodejs,
+  node-gyp,
+  fetchPnpmDeps,
+  fetchFromGitHub,
+  pnpm_10,
+  pnpmConfigHook,
+  stdenv,
+  lib,
+  vips,
+  pkg-config,
+  python3,
+}:
+let
+  pnpm = pnpm_10;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "papra";
+  version = "26.2.2";
+  src = fetchFromGitHub {
+    owner = "papra-hq";
+    repo = "papra";
+    tag = "@papra/app@${finalAttrs.version}";
+    hash = "sha256-0MIar+fBwXRE8LlVLZDx/C0GOYVpobDTqFwkMs2k06Y=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+    node-gyp
+    python3
+    pkg-config
+    pnpmConfigHook
+    pnpm
+  ];
+
+  buildInputs = [
+    vips
+  ];
+
+  env.SHARP_FORCE_GLOBAL_LIBVIPS = 1;
+  env.npm_config_nodedir = nodejs;
+
+  postPatch = ''
+    substituteInPlace apps/papra-server/src/modules/app/static-assets/static-assets.routes.ts \
+      --replace-fail "./public" "$out/lib/public" \
+      --replace-fail "public/index.html" "$out/lib/public/index.html"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm config set inject-workspace-packages true
+
+    pushd node_modules/sharp
+    pnpm run install
+    popd
+
+    pnpm --filter "@papra/app-client..." run build
+    pnpm --filter "@papra/app-server..." run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+
+    pnpm deploy --filter=@papra/app-server --prod $out/lib/
+
+    mkdir -p $out/lib/public
+    cp -r apps/papra-client/dist/* $out/lib/public/
+
+    makeWrapper "${lib.getExe nodejs}" $out/bin/papra \
+      --add-flags "$out/lib/dist/index.js" \
+      --set "NODE_PATH" $out/lib/node_modules
+
+    runHook postInstall
+  '';
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-NQakyRlL6deG13yt+FlmVcVvEkNWHW0Lhf/3NecfwaE=";
+    pnpmWorkspaces = [
+      "@papra/app-client..."
+      "@papra/app-server..."
+    ];
+  };
+
+  meta = {
+    description = "Open-source document management platform designed to help you organize, secure, and archive your files effortlessly.";
+    homepage = "https://papra.app/";
+    changelog = "https://github.com/papra-hq/papra/releases";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ wariuccio ];
+  };
+})
