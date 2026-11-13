From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signed: init at 0.3.2
Date: Fri, 13 Nov 2026 11:43:30 +0000
Message-ID: <587626.patch.ed192e7c6bb0@nixpkgs.nixlore.dev>
In-Reply-To: <587626@nixpkgs.nixlore.dev>
References: <587626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587626/commits/ed192e7c6bb07ce5ea2f77bf9844e997de173f0d
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

signed is a Qt application to sign PDFs with digital signatures
and fill them in with text and dates.

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/si/signed/package.nix | 96 ++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/si/signed/package.nix

diff --git a/pkgs/by-name/si/signed/package.nix b/pkgs/by-name/si/signed/package.nix
new file mode 100644
index 000000000000..1749d01eb30c
--- /dev/null
+++ b/pkgs/by-name/si/signed/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ctestCheckHook,
+  makeFontsConf,
+  openssl,
+  pkg-config,
+  python3,
+  qt6Packages,
+  qpdf,
+  nss,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "signed";
+  version = "0.3.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "omacom";
+    repo = "signed";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gTaHcPbmHrXbg8qWuWrSgprEyy34imRrQUFPK4uBh0A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  # Text stamped into PDFs asks for Noto Sans; like other font choices it is left to the
+  # user (upstream's PKGBUILD depends on noto-fonts), and fontconfig falls back without it.
+  buildInputs = [
+    qt6Packages.qtbase
+    qt6Packages.qtdeclarative
+    qt6Packages.qtwayland
+    qt6Packages.poppler
+    qpdf
+  ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    nss.tools
+    openssl
+    python3
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    # The CLI tests count stderr lines, so silence fontconfig's missing-config error.
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ ]; }}
+    export QT_PLUGIN_PATH="${qt6Packages.qtbase}/${qt6Packages.qtbase.qtPluginPrefix}:${qt6Packages.qtdeclarative}/${qt6Packages.qtbase.qtPluginPrefix}"
+    export QML2_IMPORT_PATH="${qt6Packages.qtdeclarative}/${qt6Packages.qtbase.qtQmlPrefix}"
+  '';
+
+  # CMakeLists.txt has no install rules.
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 signed "$out/bin/signed"
+    install -Dm644 ../pkgbuild/signed.svg "$out/share/icons/hicolor/scalable/apps/signed.svg"
+    install -Dm644 ../pkgbuild/signed.desktop "$out/share/applications/signed.desktop"
+    runHook postInstall
+  '';
+
+  # certutil and pk12util create and import the sealing certificates.
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ nss.tools ])
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sign PDFs and fill them in with text and dates";
+    homepage = "https://github.com/omacom/signed";
+    changelog = "https://github.com/omacom/signed/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux;
+    mainProgram = "signed";
+  };
+})
