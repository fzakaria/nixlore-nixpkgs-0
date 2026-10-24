From: "grizzlywer" <grizzlywer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] addonforge: init at 0.3.0-b17
Date: Sat, 24 Oct 2026 10:41:32 +0000
Message-ID: <578275.patch.df5a5faac562@nixpkgs.nixlore.dev>
In-Reply-To: <578275@nixpkgs.nixlore.dev>
References: <578275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578275/commits/df5a5faac562a0c529b1a110b8b11006e8f83495
X-GitHub-Login: Grizzlywer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ad/addonforge/override-tauri.conf.json    |  6 ++
 pkgs/by-name/ad/addonforge/package.nix        | 58 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ad/addonforge/override-tauri.conf.json
 create mode 100644 pkgs/by-name/ad/addonforge/package.nix

diff --git a/pkgs/by-name/ad/addonforge/override-tauri.conf.json b/pkgs/by-name/ad/addonforge/override-tauri.conf.json
new file mode 100644
index 000000000000..52660663411d
--- /dev/null
+++ b/pkgs/by-name/ad/addonforge/override-tauri.conf.json
@@ -0,0 +1,6 @@
+{
+  "build": {
+    "beforeBuildCommand": "",
+    "frontendDist": "./dist"
+  }
+}
\ No newline at end of file
diff --git a/pkgs/by-name/ad/addonforge/package.nix b/pkgs/by-name/ad/addonforge/package.nix
new file mode 100644
index 000000000000..e95d618de94e
--- /dev/null
+++ b/pkgs/by-name/ad/addonforge/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  cargo-tauri,
+  pkg-config,
+  wrapGAppsHook4,
+  webkitgtk_4_1,
+  glib-networking,
+  librsvg,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "addonforge";
+  version = "0.3.0-b17";
+
+  src = fetchFromGitHub {
+    owner = "Topher121";
+    repo = "AddonForge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fSIluQj9RkXOhAyBj60E9Ns+tfe1J9nH5klfrLcbjKM=";
+  };
+
+  cargoHash = "sha256-CXtRuzhtnZcDTnkQB+onwm30gQRzTxVQGRp36l78iWc=";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  preBuild = ''
+    cp -r ui src-tauri/dist
+  '';
+
+  tauriBuildFlags = "-c ${./override-tauri.conf.json}";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook4
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    webkitgtk_4_1
+    librsvg
+  ];
+
+  meta = with lib; {
+    description = "World of Warcraft Forever add-on manager with a GUI";
+    longDescription = "Small, private, open-source addon manager for WoW: Forever. No ads, no accounts, no telemetry. Installs straight from GitHub, Wago, WoWInterface and TukUI.";
+    homepage = "https://github.com/Topher121/AddonForge";
+    license = licenses.mit;
+    maintainers = [ maintainers.Grizzlywer ];
+    platforms = platforms.linux;
+    mainProgram = "addonforge";
+  };
+})
