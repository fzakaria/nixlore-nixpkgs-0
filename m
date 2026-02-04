From: "Ethan Turkeltaub" <ethan@turkeltaub.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tracearr: init at 2.5.1
Date: Wed, 04 Feb 2026 16:53:40 +0000
Message-ID: <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972/commits/09431a1de04dc2eed6ab9ff4207ad9940b17bfd7
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracearr/package.nix | 105 +++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/tr/tracearr/package.nix

diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
new file mode 100644
index 000000000000..b82cb04048d2
--- /dev/null
+++ b/pkgs/by-name/tr/tracearr/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  pnpm_12,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeWrapper,
+  nodejs-slim_22,
+  fetchFromGitHub,
+  turbo,
+  nix-update-script,
+}:
+let
+  pnpm = pnpm_12.override { nodejs-slim = nodejs-slim_22; };
+  nodejs = nodejs-slim_22;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tracearr";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "connorgallopo";
+    repo = "Tracearr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r0hfoZn005oEjxP32hUW+rqztkEHXHOTbfTEEUDN9yU=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-u1/mfBG+IxXQdKaTdCWeIwGKl4Eo1aMq7uMhachfef4=";
+  };
+
+  strictDeps = true;
+
+  env.NODE_ENV = "production";
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpmConfigHook
+    pnpm
+    turbo
+  ];
+
+  buildInputs = [ nodejs ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    turbo build --env-mode=loose
+
+    runHook postBuild
+  '';
+
+  doCheck = false;
+
+  checkPhase = ''
+    runHook preCheck
+
+    turbo test --env-mode=loose
+
+    runHook postCheck
+  '';
+
+  preInstall = ''
+    find . -type f \( -name "*.d.ts" -o -name "*.map" \) -delete
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{lib/tracearr/apps,bin}
+
+    cp -r {node_modules,packages,data} $out/lib/tracearr
+    cp -r apps/{server,web} $out/lib/tracearr/apps
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/tracearr \
+      --add-flags $out/lib/tracearr/apps/server/dist/index.js \
+      --set NODE_PATH "$out/lib/tracearr/node_modules:$out/lib/tracearr/apps/server/node_modules:$out/lib/tracearr/apps/web/node_modules" \
+      --set-default APP_VERSION ${finalAttrs.version} \
+      --set-default APP_TAG v${finalAttrs.version} \
+      --set-default NODE_ENV production
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    find $out/lib -xtype l -delete
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Real-time monitoring for Plex, Jellyfin, and Emby servers. Track streams, analyze playback, and detect account sharing from a single dashboard.";
+    mainProgram = "tracearr";
+    homepage = "https://tracearr.com";
+    license = lib.licenses.unfree; # Marked unfree due to licensing issues upstream: https://github.com/connorgallopo/Tracearr/issues/702
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ ethnt ];
+  };
+})
