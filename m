From: "joncorv" <joncorv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filera: init at 0.4.6
Date: Tue, 04 Nov 2025 00:34:47 +0000
Message-ID: <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
In-Reply-To: <458290@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290/commits/200f9c50d3e28b1745424dc376905031449ab936
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filera/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/fi/filera/package.nix

diff --git a/pkgs/by-name/fi/filera/package.nix b/pkgs/by-name/fi/filera/package.nix
new file mode 100644
index 000000000000..124b7732d928
--- /dev/null
+++ b/pkgs/by-name/fi/filera/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenvNoCC,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  glib-networking,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "filera";
+  version = "0.4.6";
+
+  src = fetchFromGitHub {
+    owner = "joncorv";
+    repo = "filera";
+    tag = "filera-v${finalAttrs.version}";
+    hash = "sha256-T55F8R+WH38Q4lMPTakR4m7A9ELiJaIPTT4BR3p62cA=";
+  };
+
+  cargoHash = "sha256-7dQt1VEJC9Ia9FnL9wFsIqnqoUeaq8E3DayF9lG9kd8=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-p+AI4hsHjjG8kXDk4fOqKclMCWx7NA8Tyv5xhfHxExs=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ wrapGAppsHook4 ];
+
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern file management application built with Tauri";
+    homepage = "https://github.com/joncorv/filera";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ joncorv ];
+    mainProgram = "filera";
+    platforms = lib.platforms.linux;
+  };
+})
