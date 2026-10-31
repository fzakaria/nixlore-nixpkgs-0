From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-meet: init at 1.0.14
Date: Sat, 31 Oct 2026 23:13:37 +0000
Message-ID: <581576.patch.508f5b1c1511@nixpkgs.nixlore.dev>
In-Reply-To: <581576@nixpkgs.nixlore.dev>
References: <581576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581576/commits/508f5b1c1511f0e349014aacb4bdd67b37d2e2f7
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-meet/darwin.nix  | 38 ++++++++++++++
 pkgs/by-name/pr/proton-meet/linux.nix   | 65 +++++++++++++++++++++++
 pkgs/by-name/pr/proton-meet/package.nix | 68 +++++++++++++++++++++++++
 3 files changed, 171 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-meet/darwin.nix
 create mode 100644 pkgs/by-name/pr/proton-meet/linux.nix
 create mode 100644 pkgs/by-name/pr/proton-meet/package.nix

diff --git a/pkgs/by-name/pr/proton-meet/darwin.nix b/pkgs/by-name/pr/proton-meet/darwin.nix
new file mode 100644
index 000000000000..f4d272349bc1
--- /dev/null
+++ b/pkgs/by-name/pr/proton-meet/darwin.nix
@@ -0,0 +1,38 @@
+{
+  stdenvNoCC,
+  undmg,
+  pname,
+  version,
+  passthru,
+  meta,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  # The app is signed and notarized by Proton; the fixup phase would strip its
+  # Mach-O files and replace the Developer ID signatures with ad-hoc ones.
+  dontFixup = true;
+
+  inherit passthru meta;
+})
diff --git a/pkgs/by-name/pr/proton-meet/linux.nix b/pkgs/by-name/pr/proton-meet/linux.nix
new file mode 100644
index 000000000000..becada1bb7a0
--- /dev/null
+++ b/pkgs/by-name/pr/proton-meet/linux.nix
@@ -0,0 +1,65 @@
+{
+  stdenvNoCC,
+  dpkg,
+  makeWrapper,
+  electron,
+  asar,
+  lib,
+  version,
+  pname,
+  passthru,
+  meta,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    asar
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # process.resourcesPath would point into the nixpkgs electron package, so
+  # loading.html and error-network.html would not be found; point it at the
+  # copy of upstream's resources/ installed below and repack the ASAR archive.
+  preInstall = ''
+    asar extract usr/lib/proton-meet/resources/app.asar tmp
+    rm usr/lib/proton-meet/resources/app.asar
+    substituteInPlace tmp/.webpack/main/index.js \
+      --replace-fail "process.resourcesPath" "'$out/share/proton-meet'"
+    asar pack tmp/ usr/lib/proton-meet/resources/app.asar
+    rm -fr tmp
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/proton-meet
+    cp -r usr/share/ $out/
+    cp -r usr/lib/proton-meet/resources/* $out/share/proton-meet/
+    runHook postInstall
+  '';
+
+  # ELECTRON_FORCE_IS_PACKAGED makes app.isPackaged true, which the app needs
+  # for its bundled loading/error pages and its TLS certificate pinning.
+  preFixup = ''
+    makeWrapper ${lib.getExe electron} $out/bin/proton-meet \
+      --add-flags $out/share/proton-meet/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+  '';
+
+  inherit passthru meta;
+})
diff --git a/pkgs/by-name/pr/proton-meet/package.nix b/pkgs/by-name/pr/proton-meet/package.nix
new file mode 100644
index 000000000000..8d62a568c5b1
--- /dev/null
+++ b/pkgs/by-name/pr/proton-meet/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchurl,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
+}:
+let
+  pname = "proton-meet";
+  version = "1.0.14";
+
+  passthru = {
+    sources = {
+      "x86_64-linux" = fetchurl {
+        url = "https://proton.me/download/meet/linux/${version}/ProtonMeet-desktop.deb";
+        hash = "sha256-7j90Yk7zddMVjEnZHuHPUwMsy3Cak3uuZU7EgBlh6QM=";
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://proton.me/download/meet/macos/${version}/ProtonMeet-desktop.dmg";
+        hash = "sha256-hkZF5hPtaTNmk6liSFzKagXSZsCI42/FG1LqTAjTxiY=";
+      };
+    };
+    updateScript = writeShellScript "update-proton-meet" ''
+      set -euo pipefail
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          jq
+          common-updater-scripts
+        ]
+      }"
+      # Proton lists releases as Stable before they are rolled out to everyone,
+      # so only consider fully rolled out ones.
+      NEW_VERSION=$(curl --fail --silent --show-error --location https://proton.me/download/meet/linux/version.json | jq --exit-status --raw-output '[.Releases[] | select(.CategoryName == "Stable" and .RolloutProportion == 1)] | max_by(.Version | split(".") | map(tonumber)) | .Version')
+      # Never downgrade, e.g. while a newer release is still being rolled out.
+      newer=$(jq --null-input --arg new "$NEW_VERSION" --arg old "${version}" '($new | split(".") | map(tonumber)) > ($old | split(".") | map(tonumber))')
+      if [[ "$newer" != true ]]; then
+          echo "No newer stable version (packaged ${version}, feed $NEW_VERSION)."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs meta.platforms}; do
+        update-source-version "proton-meet" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
+  };
+
+  meta = {
+    description = "Desktop client for Proton's end-to-end encrypted video conferencing service";
+    homepage = "https://proton.me/meet";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ WitteShadovv ];
+    platforms = builtins.attrNames passthru.sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "proton-meet";
+    mainDarwinApp = "Proton Meet.app";
+  };
+in
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit
+    pname
+    version
+    passthru
+    meta
+    ;
+}
