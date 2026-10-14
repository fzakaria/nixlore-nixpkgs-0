From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/56] fluxer-api: init at 2026.930.210404
Date: Wed, 14 Oct 2026 17:10:31 +0000
Message-ID: <574069.patch.e0e9d60802c1@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/e0e9d60802c1f7398947558b8a95123abf7ee027
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/api.nix     | 83 ++++++++++++++++++++++++
 pkgs/servers/web-apps/fluxer/default.nix |  1 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/api.nix

diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
new file mode 100644
index 000000000000..59f4b2d0bbeb
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/api.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  pnpm_11,
+  nodejs_26,
+  nodejs-slim_26,
+  pkg-config,
+  pnpmConfigHook,
+  makeBinaryWrapper,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  lib,
+}:
+let
+  nodejs = nodejs_26;
+  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fluxer-api";
+  version = "2026.930.210404";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-M5QhtnNjQntceGmkzmOg3HBpXIaey2Yx3Pp3PB44i9g=";
+  };
+
+  env.npm_config_nodedir = nodejs;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+    pkg-config
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-B4V0odz6wbmjspaxQ+1Af3TvXR9b6lvwo5LtNs31M8I=";
+
+    pnpmWorkspaces = [ "fluxer_api" ];
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter fluxer_api run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+
+    pnpm config set --location=project injectWorkspacePackages true
+    pnpm deploy \
+      --filter=fluxer_api \
+      --prod \
+      $out/lib
+
+    mkdir -p $out/lib/public
+    cp -r fluxer_api/dist/* $out/lib/public/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api \
+      --add-flags "$out/lib/dist/AppEntrypoint.js" \
+      --set "NODE_PATH" $out/lib/node_modules
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "HTTP API and background workers for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+    mainProgram = "fluxer-api";
+  };
+})
diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 0237d1ec9cb8..84bc8ee5d270 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -1,4 +1,5 @@
 { callPackage, ... }:
 {
   admin = callPackage ./admin.nix { };
+  api = callPackage ./api.nix { };
 }
