From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firelink: init at 1.3.1
Date: Mon, 31 Aug 2026 06:37:55 +0000
Message-ID: <558260.patch.2f47f952d387@nixpkgs.nixlore.dev>
In-Reply-To: <558260@nixpkgs.nixlore.dev>
References: <558260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558260/commits/2f47f952d387e3b84d927404eac13bddecea3e19
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firelink/package.nix | 103 +++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/fi/firelink/package.nix

diff --git a/pkgs/by-name/fi/firelink/package.nix b/pkgs/by-name/fi/firelink/package.nix
new file mode 100644
index 000000000000..0a2142d04944
--- /dev/null
+++ b/pkgs/by-name/fi/firelink/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs_22,
+  npmHooks,
+  pkg-config,
+  wrapGAppsHook3,
+  glib-networking,
+  openssl,
+  webkitgtk_4_1,
+  gtk3,
+  libsoup_3,
+  libayatana-appindicator,
+
+  aria2,
+  deno,
+  ffmpeg,
+  yt-dlp,
+}:
+let
+  target = stdenv.hostPlatform.rust.rustcTarget;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "firelink";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "nimbold";
+    repo = "Firelink";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tXNaQ2AxuvONCBKz5IgJicGShui/1TgMyZoLi3g2AOA=";
+  };
+
+  cargoHash = "sha256-OkgYW83o4hxZs6JPPcczQ1O+pT6YcEEsWof95aN0Rv0=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-9/3M/d/XOwnKjA2J7vy/C7iVlbFAIbC1y7jZ6/RDduE=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs_22
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+    gtk3
+    libsoup_3
+    libayatana-appindicator
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  tauriBuildFlags = [
+    "--config"
+    (builtins.toJSON {
+      build.beforeBuildCommand = "";
+    })
+  ];
+
+  preBuild = ''
+    export VITE_BUILD_ID="nixpkgs-firelink-${finalAttrs.version}"
+    npm run build
+
+    mkdir -p "src-tauri/engine-dist/${target}"
+    ln -s ${lib.getExe aria2} "src-tauri/engine-dist/${target}/aria2c-${target}"
+    ln -s ${lib.getExe deno} "src-tauri/engine-dist/${target}/deno-${target}"
+    ln -s ${lib.getExe ffmpeg} "src-tauri/engine-dist/${target}/ffmpeg-${target}"
+    ln -s ${lib.getExe yt-dlp} "src-tauri/engine-dist/${target}/yt-dlp-${target}"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
+    )
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "A fast cross-platform desktop download manager powered by Rust and Tauri";
+    homepage = "https://github.com/nimbold/Firelink";
+    license = lib.licenses.mit;
+    mainProgram = "firelink";
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    platforms = lib.platforms.linux;
+  };
+})
