From: "wduo87391" <wduo87391@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 10:36:38 +0000
Message-ID: <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
In-Reply-To: <524799@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799/commits/2391734f4f4c7bbeddbdc21e23bf60b5c5583661
X-GitHub-Login: wduo87391
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini-2.5-Flash
---
 pkgs/by-name/pr/project-graph/package.nix | 95 +++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/pr/project-graph/package.nix

diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
new file mode 100644
index 000000000000..46a74d44b707
--- /dev/null
+++ b/pkgs/by-name/pr/project-graph/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpm_10,
+  nodejs_24,
+  cargo-tauri,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+  glib-networking,
+  wrapGAppsHook4,
+  pnpmConfigHook,
+  jq,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "project-graph";
+  version = "3.0.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "graphif";
+    repo = "project-graph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QC1YTcyH7q+TJiGLF7zjKTe1OcfFd74fSFr+23iYMyQ=";
+  };
+
+  cargoHash = "sha256-bsRX+iVo2jInWZvrX1fVE2oAqM8L/5zNzjRwtoviQN0=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-sTThym++UWKpKFZqhQJCewRKtdYe1tKNcESrxyxpLmY=";
+  };
+
+  postPatch = ''
+    TAURI_CONFIG="app/src-tauri/tauri.conf.json"
+    if [ -f "$TAURI_CONFIG" ]; then
+      echo "Applying Tauri v2 sandbox patches via jq..."
+      ${jq}/bin/jq '.bundle.targets = [] | .bundle.createUpdaterArtifacts = false' "$TAURI_CONFIG" > temp.json && mv temp.json "$TAURI_CONFIG"
+    fi
+  '';
+
+  preConfigure = ''
+    export HOME="$TMPDIR"
+  '';
+
+  preBuild = ''
+    pnpm run build
+  '';
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    pnpmConfigHook
+    nodejs_24
+    pnpm_10
+    pkg-config
+    jq
+    wrapGAppsHook4
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+  ];
+
+  cargoRoot = "app/src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  docheck = true;
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Node-based visual tool for organizing thoughts and notes";
+    homepage = "https://graphif.dev";
+    license = with lib.licenses; [
+      mit
+      gpl3Plus
+    ];
+    mainProgram = "project-graph";
+    maintainers = with lib.maintainers; [ wduo87391 ];
+    platforms = lib.platforms.linux;
+  };
+})
