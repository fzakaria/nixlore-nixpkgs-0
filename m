From: "Luca Fulchir" <luca@fulchir.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkycap: init at v26.9.6
Date: Tue, 01 Sep 2026 16:25:17 +0000
Message-ID: <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
In-Reply-To: <558841@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841/commits/de63d782a5b777cf20d3828e4b3c97a8aa7873c4
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Qwen3.8-27B)
Signed-off-by: Luca Fulchir <luca@fulchir.it>
---
 pkgs/by-name/in/inkycap/package.nix | 135 ++++++++++++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/in/inkycap/package.nix

diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
new file mode 100644
index 000000000000..d8b02507548d
--- /dev/null
+++ b/pkgs/by-name/in/inkycap/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromForgejo,
+  buildNpmPackage,
+  cargo-tauri,
+  glib-networking,
+  gst_all_1,
+  libayatana-appindicator,
+  libsecret,
+  nodejs,
+  perl,
+  pkg-config,
+  tinymist,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+}:
+
+let
+  version = "26.9.6";
+  src = fetchFromForgejo {
+    domain = "codefloe.com";
+    owner = "InkyCap";
+    repo = "app";
+    tag = "v${version}";
+    hash = "sha256-X4KjRHUDYx0C61gBa5vr9i1u0DOZok1AUTwe6srVhy4=";
+  };
+  changelog = "https://codefloe.com/InkyCap/app/releases/tag/v${version}";
+  homepage = "http://inkycap.org/";
+  license = lib.licenses.liliq-p-11;
+  maintainers = with lib.maintainers; [ luker ];
+
+  # from TINYMIST_VERSION in scripts/download-tinymist.sh.
+  # developer says it should work with newer version, but no guarantees.
+  requiredTinymistVersion = "0.15.2";
+
+  frontend = buildNpmPackage (finalAttrs: {
+    pname = "inkycap-frontend";
+    inherit version src;
+
+    npmDepsHash = "sha256-vXf4W3U5EIzqHRdUkIy1z+0+umMbR1AflQ31pJCo37M=";
+
+    # The npm hook installs with `npm ci --ignore-scripts`, so the
+    # postinstall script (patch-package) never runs. Apply the patches
+    # from patches/ explicitly, before the bundle.
+    preBuild = ''
+      ./node_modules/.bin/patch-package
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out
+      runHook postInstall
+    '';
+
+    meta = {
+      inherit
+        changelog
+        homepage
+        license
+        maintainers
+        ;
+      description = "Frontend assets for InkyCap";
+    };
+  });
+in
+assert (builtins.compareVersions requiredTinymistVersion tinymist.version) <= 0;
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "inkycap";
+  inherit version src;
+
+  __structuredAttrs = true;
+
+  cargoRoot = "src-tauri";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src cargoRoot;
+    hash = "sha256-NHlLURI2O2W28gAWGZd6Hx7lWOXn8LNeoiubReRA5Bo=";
+  };
+  buildAndTestSubdir = "src-tauri";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    pkg-config
+    perl
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib-networking
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-libav
+    libayatana-appindicator
+    libsecret
+    webkitgtk_4_1
+  ];
+
+  postPatch = ''
+    # Tauri expects sidecars as binaries/<name>-<triple>.
+    # make sure nixpkgs version and package version are synchronized
+    install -Dm755 ${tinymist}/bin/tinymist \
+      "src-tauri/binaries/inkycap-tinymist-${stdenv.hostPlatform.rust.rustcTargetSpec}"
+
+    cp -r ${frontend} dist
+
+    # The frontend is already built; drop beforeBuildCommand so the
+    # tauri CLI does not re-run `npm run build`
+    substituteInPlace src-tauri/tauri.conf.json \
+      --replace-fail '"beforeBuildCommand": "npm run build"' "" \
+      --replace-fail '"beforeDevCommand": "npm run dev",' '"beforeDevCommand": "npm run dev"'
+  '';
+
+  doCheck = false;
+
+  meta = {
+    inherit
+      changelog
+      homepage
+      license
+      maintainers
+      ;
+    description = "Personal knowledge management (PKM) tool that uses Typst markup";
+    longDescription = ''
+      InkyCap is a personal knowledge management tool that helps you explore
+      ideas and write. Tailored for academic workflows, research, writing,
+      task and date awareness; InkyCap provides flexible ways to organize
+      your information.
+    '';
+    platforms = lib.platforms.linux;
+    mainProgram = "inkycap";
+  };
+})
