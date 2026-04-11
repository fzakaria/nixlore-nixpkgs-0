From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] qbz: init at 1.2.2
Date: Sat, 11 Apr 2026 09:42:04 +0000
Message-ID: <508917.patch.670cac879ede@nixpkgs.nixlore.dev>
In-Reply-To: <508917@nixpkgs.nixlore.dev>
References: <508917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508917/commits/670cac879ede7008861577fb039252fad6fe027e
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 74247edddfff702ee41938750d73d8a2e4206172)
---
 pkgs/by-name/qb/qbz/package.nix | 89 +++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/qb/qbz/package.nix

diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
new file mode 100644
index 000000000000..975648cf27fc
--- /dev/null
+++ b/pkgs/by-name/qb/qbz/package.nix
@@ -0,0 +1,89 @@
+{
+  alsa-lib,
+  cargo-tauri,
+  clang,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  libappindicator,
+  libappindicator-gtk3,
+  libayatana-appindicator,
+  llvmPackages,
+  makeWrapper,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "qbz";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "vicrodh";
+    repo = "qbz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KTnOK1cergq48UiPR7pCfXNk8MsC3eUaLe3JclCCLjE=";
+  };
+
+  cargoHash = "sha256-H9leYEYTy7H/I84/lrVBbyiETAmiGj9anPccgq3rRNg=";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  npmDeps = fetchNpmDeps {
+    name = "qbz-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-Bpb91QV0cZFX9DzTmPKy2KupPRFnidUi9Ka90AXxZ3I=";
+  };
+
+  env.LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    clang
+    makeWrapper
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libappindicator-gtk3
+    openssl
+    webkitgtk_4_1
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libappindicator
+          libayatana-appindicator
+        ]
+      }
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A native, full-featured hi-fi Qobuz desktop player for Linux, with fast, bit-perfect audio playback";
+    homepage = "https://qbz.lol";
+    changelog = "https://github.com/vicrodh/qbz/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    mainProgram = "qbz";
+    platforms = lib.platforms.linux;
+  };
+})
