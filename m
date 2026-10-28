From: "hz2" <dev.json2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flipperzero-tools: init at 0.15.0
Date: Wed, 28 Oct 2026 13:12:34 +0000
Message-ID: <580049.patch.30906d063ed8@nixpkgs.nixlore.dev>
In-Reply-To: <580049@nixpkgs.nixlore.dev>
References: <580049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580049/commits/30906d063ed8c24b975f2836b1fcee94ec92da89
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/fl/flipperzero-tools/package.nix | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/fl/flipperzero-tools/package.nix

diff --git a/pkgs/by-name/fl/flipperzero-tools/package.nix b/pkgs/by-name/fl/flipperzero-tools/package.nix
new file mode 100644
index 000000000000..927db389bfff
--- /dev/null
+++ b/pkgs/by-name/fl/flipperzero-tools/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  udev,
+  llvmPackages,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "flipperzero-tools";
+  __structuredAttrs = true;
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "flipperzero-rs";
+    repo = "flipperzero";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jp0iYZFHg6+3gZrIKqpk2BqAWWV4nhy5om1kQVapTsA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/tools";
+
+  cargoHash = "sha256-kn4CgvEZMSXWS5kOpyZAclo10CHIyVDh21lQBlJa0yk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ udev ];
+
+  # upstream binary names are generic; prefix the ones that would clash on PATH.
+  # fap-lld and run-fap keep their names since project cargo configs call them.
+  postInstall = ''
+    mv $out/bin/storage $out/bin/flipperzero-storage
+    mv $out/bin/serial_cli $out/bin/flipperzero-serial-cli
+    mv $out/bin/generate-bindings $out/bin/flipperzero-generate-bindings
+    # bindgen loads libclang at runtime
+    wrapProgram $out/bin/flipperzero-generate-bindings \
+      --set-default LIBCLANG_PATH ${lib.getLib llvmPackages.libclang}/lib
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Host tools for Rust on the Flipper Zero: FAP linker, serial storage and app runner";
+    homepage = "https://github.com/flipperzero-rs/flipperzero";
+    changelog = "https://github.com/flipperzero-rs/flipperzero/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hz2 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "fap-lld";
+  };
+})
