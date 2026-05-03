From: "Connor Davis" <connor@scequ.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] retrom,retrom-service: init at 0.8.4
Date: Sun, 03 May 2026 05:17:13 +0000
Message-ID: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
In-Reply-To: <516038@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038/commits/13054d98adf1892d6bed131f8bdb55360845431b
X-GitHub-Login: ConcurAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retrom-service/package.nix |  84 +++++++++++++++
 pkgs/by-name/re/retrom/package.nix         | 116 +++++++++++++++++++++
 2 files changed, 200 insertions(+)
 create mode 100644 pkgs/by-name/re/retrom-service/package.nix
 create mode 100644 pkgs/by-name/re/retrom/package.nix

diff --git a/pkgs/by-name/re/retrom-service/package.nix b/pkgs/by-name/re/retrom-service/package.nix
new file mode 100644
index 000000000000..48b70778deaa
--- /dev/null
+++ b/pkgs/by-name/re/retrom-service/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  pkg-config,
+  rustPlatform,
+  pnpmConfigHook,
+  pnpm_10,
+  nodejs_24,
+  faketty,
+  perl,
+  protobuf_29,
+  openssl,
+  makeWrapper,
+
+  retrom,
+  withEmbeddedDb ? false,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "retrom-service";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # client and service designed for matching version
+  inherit (retrom)
+    version
+    src
+    pnpmDeps
+    cargoDeps
+    ;
+
+  cargoBuildFeatures = lib.optional withEmbeddedDb "embedded_db";
+
+  buildAndTestSubdir = "packages/service";
+
+  nativeBuildInputs = [
+    pkg-config
+    pnpmConfigHook
+    pnpm_10
+    nodejs_24
+    faketty
+    perl
+    protobuf_29
+    makeWrapper
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  env = {
+    CI = "true";
+    NX_NO_CLOUD = "true";
+    NX_DAEMON = "false";
+    OPENSSL_NO_VENDOR = "1";
+    VITE_BASE_URL = "/web";
+  };
+
+  preBuild = ''
+    # See https://github.com/nrwl/nx/issues/22445
+    faketty pnpm nx build retrom-client-web
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/retrom/
+    cp -r packages/client-web/dist $out/share/retrom/
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/retrom-service --set RETROM_WEB_DIR $out/share/retrom
+  '';
+
+  meta = {
+    description = "Server component of the Retrom game library management service";
+    homepage = "https://github.com/JMBeresford/retrom";
+    changelog = "https://github.com/JMBeresford/retrom/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      concurac
+    ];
+    # Upstream supports macOS and Windows but only Linux has so far been tested
+    platforms = lib.platforms.linux;
+    mainProgram = "retrom-service";
+  };
+})
diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
new file mode 100644
index 000000000000..63220f85ee57
--- /dev/null
+++ b/pkgs/by-name/re/retrom/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  pkg-config,
+  rustPlatform,
+  cargo-tauri,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+  pnpm_10,
+  nodejs_24,
+  faketty,
+  perl,
+  protobuf_29,
+  webkitgtk_4_1,
+  openssl,
+  glib-networking,
+  gst_all_1,
+  postgresql_17,
+  wrapGAppsHook3,
+  fetchFromGitHub,
+  nix-update-script,
+
+  embeddedDbOpts ? { },
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "retrom";
+  version = "0.8.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "JMBeresford";
+    repo = "retrom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R2Ls9KFRqcRv6HYDWoK5otPx/8K9O+T5xLpA8RnwkDg=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-5FkJc/rtptg4ZWlf1NU/57Ga8cLbW1LVc4MLxs+iyrA=";
+  };
+
+  cargoHash = "sha256-SxA3e5mts2WMjkXuIwsyvUKM6YK0W50vi17GL++LZQY=";
+
+  buildAndTestSubdir = "packages/client";
+
+  nativeBuildInputs = [
+    pkg-config
+    pnpmConfigHook
+    pnpm_10
+    nodejs_24
+    faketty
+    perl
+    protobuf_29
+    cargo-tauri.hook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+    webkitgtk_4_1
+    glib-networking
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ];
+
+  env = {
+    CI = "true";
+    NX_NO_CLOUD = "true";
+    NX_DAEMON = "false";
+    OPENSSL_NO_VENDOR = "1";
+  };
+
+  # Patch source to use system postgres install
+  postPatch =
+    let
+      opts = lib.concatMapAttrsStringSep "&" (name: value: "${name}=${value}") (
+        {
+          installation_dir = postgresql_17;
+          trust_installation_dir = "true";
+          "configuration.unix_socket_directories" = "/tmp";
+        }
+        // embeddedDbOpts
+      );
+    in
+    ''
+      substituteInPlace plugins/retrom-plugin-standalone/src/desktop.rs \
+        --replace-fail \
+          "?data_dir={}&password_file={}" \
+          "?data_dir={}&password_file={}&${opts}"
+      substituteInPlace packages/client/tauri.conf.json \
+        --replace-fail '"https://github.com/JMBeresford/retrom/releases/latest/download/latest.json"' ""
+    '';
+
+  preBuild = ''
+    # See https://github.com/nrwl/nx/issues/22445
+    faketty pnpm nx build:desktop retrom-client-web
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Desktop client for the Retrom game library management service";
+    homepage = "https://github.com/JMBeresford/retrom";
+    changelog = "https://github.com/JMBeresford/retrom/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      concurac
+    ];
+    # Upstream supports macOS and Windows but only Linux has so far been tested
+    platforms = lib.platforms.linux;
+    mainProgram = "Retrom";
+  };
+})
