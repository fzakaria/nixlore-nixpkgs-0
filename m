From: "yancey" <an032601@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hatoba: init at 0.8.6
Date: Thu, 19 Nov 2026 08:20:21 +0000
Message-ID: <590274.patch.17e4db7b4ed7@nixpkgs.nixlore.dev>
In-Reply-To: <590274@nixpkgs.nixlore.dev>
References: <590274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590274/commits/17e4db7b4ed7e2fd6ebec47f3f0195b9346417cc
X-GitHub-Login: YoumingXK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatoba/package.nix | 113 +++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/ha/hatoba/package.nix

diff --git a/pkgs/by-name/ha/hatoba/package.nix b/pkgs/by-name/ha/hatoba/package.nix
new file mode 100644
index 000000000000..239d519528aa
--- /dev/null
+++ b/pkgs/by-name/ha/hatoba/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  fetchPnpmDeps,
+  npmHooks,
+  pnpm_10,
+  pnpmConfigHook,
+  nodejs,
+  cargo-tauri,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  librsvg,
+  libsoup_3,
+  sqlite,
+  libayatana-appindicator,
+  dbus,
+  webkitgtk_4_1,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "hatoba";
+  version = "0.8.6";
+
+  src = fetchFromGitHub {
+    owner = "scarletkc";
+    repo = "Hatoba";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KIN/LTTyxtRqyeut5l5XHf7ecA3Z78h5lq3skKfwd10=";
+  };
+
+  cargoHash = "sha256-HuGTxevABQRYByeWPSRQtA24WTC47Guacnq6/CJ+xJg=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 5;
+    hash = "sha256-BRFA+uJ2dEj0K0fyIOe5vvfd1TaiUCIU3XZUgTGV5hk=";
+  };
+
+  # `scripts/worker/bundle.mjs` bundles the sync Worker that the app deploys;
+  # it reads its own dependency tree in `workers/sync`.
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-worker-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/workers/sync";
+    hash = "sha256-sNWAxV46FYnh6EHjrAwEo+/JP3xjn7ZKQg99Y8ePFdU=";
+  };
+  npmRoot = "workers/sync";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pnpmConfigHook
+    pnpm_10
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus
+    gtk3
+    libayatana-appindicator
+    librsvg
+    libsoup_3
+    sqlite
+    webkitgtk_4_1
+  ];
+
+  buildAndTestSubdir = "apps/desktop/src-tauri";
+
+  postPatch = ''
+    # A Nix build has no updater signing key, and the updater artifacts are
+    # only useful for the upstream release channel.
+    substituteInPlace apps/desktop/src-tauri/tauri.conf.json \
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
+
+    # `npmConfigHook` has already populated `workers/sync/node_modules`, so the
+    # bundle script must not try to run `npm ci` (it has no network access).
+    substituteInPlace apps/desktop/src-tauri/tauri.conf.json \
+      --replace-fail 'pnpm -w worker:bundle' 'pnpm -w worker:bundle --no-install'
+  '';
+
+  # `libayatana-appindicator` is loaded with dlopen() and therefore invisible
+  # to autoPatchelfHook.
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libayatana-appindicator ]}"
+    )
+  '';
+
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Desktop SSH client with an AI assistant and end-to-end encrypted sync";
+    homepage = "https://hatoba.fog.moe";
+    changelog = "https://github.com/scarletkc/Hatoba/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "Hatoba";
+    maintainers = with lib.maintainers; [ YoumingXK ];
+  };
+})
