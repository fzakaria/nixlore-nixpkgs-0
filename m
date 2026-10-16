From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencadstudio,opencadstudio-web: init 2026.49
Date: Fri, 16 Oct 2026 06:49:48 +0000
Message-ID: <574732.patch.20158c16e284@nixpkgs.nixlore.dev>
In-Reply-To: <574732@nixpkgs.nixlore.dev>
References: <574732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574732/commits/20158c16e284e1c125b2b6b91982c99cd0e36433
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative, open source CAD application available on web and desktop
platforms

homepage: https://opencadstudio.com
changelog: https://github.com/HakanSeven12/OpenCADStudio/releases/tag/v2026.46

* add support for bundling application on darwin
* note: absolute path in `.desktop` file can raise issue, see #308324

Related to: #574149
---
 pkgs/by-name/op/opencadstudio-web/package.nix | 55 ++++++++++++
 pkgs/by-name/op/opencadstudio/package.nix     | 84 +++++++++++++++++++
 2 files changed, 139 insertions(+)
 create mode 100644 pkgs/by-name/op/opencadstudio-web/package.nix
 create mode 100644 pkgs/by-name/op/opencadstudio/package.nix

diff --git a/pkgs/by-name/op/opencadstudio-web/package.nix b/pkgs/by-name/op/opencadstudio-web/package.nix
new file mode 100644
index 000000000000..532ca1f928a4
--- /dev/null
+++ b/pkgs/by-name/op/opencadstudio-web/package.nix
@@ -0,0 +1,55 @@
+{
+  opencadstudio,
+
+  binaryen,
+  python3,
+  rustc,
+  rustPlatform,
+  trunk,
+  wasm-bindgen-cli_0_2_108,
+  zip,
+}:
+let
+  python = python3;
+  wasm-bindgen-cli = wasm-bindgen-cli_0_2_108;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opencadstudio-web";
+  inherit (opencadstudio) version src cargoHash;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    binaryen # wasm-opt
+    rustc.llvmPackages.lld
+    trunk
+    python
+    wasm-bindgen-cli
+    zip
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    trunk build --offline --release
+
+    runHook postBuild
+  '';
+
+  # already tested in opencadstudio
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    cd dist
+    mkdir -p $out
+    zip -r $out/web.zip *
+
+    runHook postInstall
+  '';
+
+  meta = (removeAttrs opencadstudio.meta [ "mainProgram" ]) // {
+    description = opencadstudio.meta.description + " (web)";
+  };
+})
diff --git a/pkgs/by-name/op/opencadstudio/package.nix b/pkgs/by-name/op/opencadstudio/package.nix
new file mode 100644
index 000000000000..f7bafd33bffe
--- /dev/null
+++ b/pkgs/by-name/op/opencadstudio/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  desktopToDarwinBundle,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opencadstudio";
+  version = "2026.49";
+  src = fetchFromGitHub {
+    owner = "HakanSeven12";
+    repo = "OpenCADStudio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fzXNO+c9ObymoGz6DG2BjY31tmBPn/z4/bnl4PH1Lh0=";
+  };
+
+  cargoHash = "sha256-RlhEeoophECeJRZ/BS+4mxRfBFTfyUdd+5SVbzPTUn8=";
+
+  __structuredAttrs = true;
+  # to test local http api (app::control::http_bridge::*)
+  __darwinAllowLocalNetworking = true;
+  strictDeps = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+  ];
+
+  cargoBuildFlags = [
+    "--bin"
+    "OpenCADStudio"
+  ];
+
+  doCheck = true;
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin (
+    lib.forEach [
+      # panicked at src/sysinfo.rs:222:9: installed RAM should be readable
+      "sysinfo::tests::host_facts_are_never_empty"
+    ] (test: "--skip=${test}")
+  );
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postInstall = ''
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/icons/hicolor/scalable/{apps,mimetypes}
+
+    install -D --mode=0444 packaging/io.github.HakanSeven12.OpenCadStudio.metainfo.xml \
+      -t $out/share/metadata
+
+    install -D --mode=0444 assets/logo.svg \
+      $out/share/icons/hicolor/scalable/apps/io.github.HakanSeven12.OpenCadStudio.svg
+
+    install -D --mode=0444 assets/mimetypes/*.svg \
+      $out/share/icons/hicolor/scalable/mimetypes
+
+    install -D --mode=0444 packaging/OpenCADStudio.desktop \
+      $out/share/applications/io.github.HakanSeven12.OpenCadStudio.desktop
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "CAD application built with Rust — 2D/3D drawing, DWG/DXF support, and GPU-accelerated rendering";
+    longDescription = ''
+      Open CAD Studio is a cross-platform application for technical drawing, layout work, and solid modeling.
+      It reads and writes DWG and DXF drawings natively, with a shared editing core across the desktop and
+      browser versions.
+    '';
+    homepage = "https://opencadstudio.com";
+    changelog = "https://github.com/HakanSeven12/OpenCADStudio/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
+    mainProgram = "OpenCADStudio";
+  };
+})
