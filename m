From: "acmdf" <233685277+acmdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vrcx-0: init at 2.32.0
Date: Tue, 20 Oct 2026 13:17:49 +0000
Message-ID: <576394.patch.1928ffbb8006@nixpkgs.nixlore.dev>
In-Reply-To: <576394@nixpkgs.nixlore.dev>
References: <576394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576394/commits/1928ffbb8006f578a41053288c20ffe8f363953a
X-GitHub-Login: acmdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx-0/package.nix | 99 ++++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/vr/vrcx-0/package.nix

diff --git a/pkgs/by-name/vr/vrcx-0/package.nix b/pkgs/by-name/vr/vrcx-0/package.nix
new file mode 100644
index 000000000000..b1157683d0ca
--- /dev/null
+++ b/pkgs/by-name/vr/vrcx-0/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  glib-networking,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  wrapGAppsHook4,
+  webkitgtk_4_1,
+  libayatana-appindicator,
+  cmake,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vrcx-0";
+  version = "2.32.0";
+
+  src = fetchFromGitHub {
+    owner = "Map1en";
+    repo = "VRCX-0";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-sB5DN5nAYb6sAX/v6/N3I9V2Ibcsvj841R2IAxmCr9g=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    wrapGAppsHook4
+    pkg-config
+    cmake
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    webkitgtk_4_1
+    libayatana-appindicator
+  ];
+
+  cargoHash = "sha256-Mo1B8nhuPtOo/rwBuaXnJerFznkAS6kOUa9MB/VxmOk=";
+
+  buildAndTestSubdir = "src-tauri";
+  # Some tests are broken currently
+  doCheck = false;
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-en3BjeWiDDQVRliu0zcQxT5aZ1DQevQB19v+mcIRJFM=";
+  };
+
+  postPatch = ''
+    node <<'NODE'
+      const fs = require('node:fs');
+
+      const tauriConfigPath = 'src-tauri/tauri.conf.json';
+      const linuxConfigPath = 'src-tauri/tauri.linux.conf.json';
+
+      const tauriConfig = JSON.parse(fs.readFileSync(tauriConfigPath, 'utf8'));
+      let config = structuredClone(tauriConfig);
+
+      const linuxConfig = JSON.parse(fs.readFileSync(linuxConfigPath, 'utf8'));
+      config = {
+          bundle: {
+              ...(linuxConfig.bundle ?? {}),
+              targets: ['appimage'],
+              createUpdaterArtifacts: false
+          }
+      };
+
+      fs.writeFileSync(linuxConfigPath, JSON.stringify(config, null, 4));
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libayatana-appindicator ]}"
+    )
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "The fast, lightweight VRCX";
+    homepage = "https://github.com/Map1en/VRCX-0";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.x86_64 ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ acmdf ];
+    mainProgram = "vrcx-0";
+  };
+})
