From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samira: init at 0.5.1
Date: Mon, 06 Oct 2025 15:03:27 +0000
Message-ID: <449163.patch.77e0f8e3bff4@nixpkgs.nixlore.dev>
In-Reply-To: <449163@nixpkgs.nixlore.dev>
References: <449163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449163/commits/77e0f8e3bff4f2d5abf155ff26f84c911ba2e780
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3542b9d27a6d0d26425fe878a7c9b9656c06334)
---
 pkgs/by-name/sa/samira/package.nix | 88 ++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/sa/samira/package.nix

diff --git a/pkgs/by-name/sa/samira/package.nix b/pkgs/by-name/sa/samira/package.nix
new file mode 100644
index 000000000000..c9c1e7a63ebe
--- /dev/null
+++ b/pkgs/by-name/sa/samira/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  cargo-tauri,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  glib-networking,
+  libayatana-appindicator,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "samira";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "jsnli";
+    repo = "Samira";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SZg4N9fm4+p2vROCx7BLdphHeWlFkQrjQETObwPP8H0=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-l6lgJsrBtnxdWFJUhm2ftrRA8yBw47EY0QA4xNYhG6c=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-XSso9/eZPqv+k+0TBL9bRXWqi9PC5LPhga2zMmVDuUE=";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    libayatana-appindicator
+    openssl
+    webkitgtk_4_1
+  ];
+
+  preFixup = ''
+    mkdir -p $out/share/lib
+    cp $src/assets/libsteam_api.so $out/share/lib
+
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "$out/share/lib"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script;
+
+  meta = {
+    description = "Steam Achievement Manager for Linux";
+    homepage = "https://github.com/jsnli/Samira";
+    changelog = "https://github.com/jsnli/Samira/releases/tag/v${finalAttrs.version}";
+    license = [
+      lib.licenses.gpl3
+      (
+        # while the license itself is unfree, it allows redistributing files
+        # inside "redistributable_bin/" directory, that `libsteam_api.so`
+        # conveniently is inside that folder
+        lib.licenses.unfreeRedistributableFirmware
+        // {
+          fullName = "Valve Corporation Steamworks SDK Access Agreement";
+          shortName = "valveSDKLicense";
+          url = "https://partner.steamgames.com/documentation/sdk_access_agreement";
+        }
+      )
+    ];
+    # the libsteam_api.so supports only x86_64-linux
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "samira";
+    maintainers = with lib.maintainers; [ perchun ];
+  };
+})
