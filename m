From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h5v: init at 0.15.0
Date: Wed, 02 Sep 2026 20:15:37 +0000
Message-ID: <559272.patch.c7b42c86f0f9@nixpkgs.nixlore.dev>
In-Reply-To: <559272@nixpkgs.nixlore.dev>
References: <559272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559272/commits/c7b42c86f0f9069aa81bd7f8e581eb136c38086a
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h5/h5v/package.nix | 84 +++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/h5/h5v/package.nix

diff --git a/pkgs/by-name/h5/h5v/package.nix b/pkgs/by-name/h5/h5v/package.nix
new file mode 100644
index 000000000000..5fd4de17524c
--- /dev/null
+++ b/pkgs/by-name/h5/h5v/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  fontconfig,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "h5v";
+  version = "0.15.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DanielHauge";
+    repo = "h5v";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xDhZG07y/InXazGmQ/FpbQJZxozOWM0DeHg4VvVM+hc=";
+  };
+
+  cargoHash = "sha256-bmQhF5pfwkIvKxmXNmIqEMP9F0DMpvtf95aIe6U3BK8=";
+
+  postPatch = ''
+    substituteInPlace Cargo.toml macros/Cargo.toml \
+      --replace-fail 'version = "0.1.0"' 'version = "${finalAttrs.version}"'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    fontconfig
+  ];
+
+  checkFlags = [
+    # sandbox-incompatible tests
+    "--skip=importing::tests::resolves_csv_input_into_generated_hdf5_columns"
+    "--skip=importing::tests::resolves_parquet_input_into_generated_hdf5_columns"
+    "--skip=importing::tests::resolves_xlsx_input_into_sheet_groups"
+    # fails in macOS CI sandbox due to lack of system fonts for chart rendering
+    "--skip=ui::preview::chart::tests::preview_log_x_ignores_raw_index_zero"
+
+    # test expects hardcoded "0.1.0" version which we correctly patched
+    "--skip=configure::loading::tests::lua_ls_config_references_support_library"
+
+    # force single-threaded tests to prevent HDF5 C-library segfaults
+    "--test-threads=1"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "h5v";
+    description = "HDF5 Terminal Viewer";
+    longDescription = ''
+      A terminal-first HDF5 explorer for charts, matrices,
+      images, compound schemas, and scripted workflows.
+    '';
+    homepage = "https://github.com/DanielHauge/h5v";
+    downloadPage = "https://github.com/DanielHauge/h5v/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/DanielHauge/h5v/commits/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    identifiers = {
+      cpeParts = lib.meta.cpeFullVersionWithVendor "DanielHauge" finalAttrs.version;
+      purlParts = {
+        type = "github";
+        namespace = "DanielHauge";
+        name = "h5v";
+        version = finalAttrs.version;
+      };
+    };
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
