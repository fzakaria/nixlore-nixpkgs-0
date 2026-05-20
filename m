From: "Usu171" <usu171@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iqmol: init at 3.2.2
Date: Wed, 20 May 2026 06:04:22 +0000
Message-ID: <522151.patch.3dc972d899e4@nixpkgs.nixlore.dev>
In-Reply-To: <522151@nixpkgs.nixlore.dev>
References: <522151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522151/commits/3dc972d899e49d712f01e38d57af2e361f02a915
X-GitHub-Login: Usu171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode:chatgpt-5.4
---
 pkgs/by-name/iq/iqmol/package.nix | 108 ++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/iq/iqmol/package.nix

diff --git a/pkgs/by-name/iq/iqmol/package.nix b/pkgs/by-name/iq/iqmol/package.nix
new file mode 100644
index 000000000000..4774078fe240
--- /dev/null
+++ b/pkgs/by-name/iq/iqmol/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gfortran,
+  pkg-config,
+  boost,
+  libarchive,
+  libGLU,
+  libsForQt5,
+  libssh2,
+  openbabel,
+  openmesh,
+  yaml-cpp,
+  zlib,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iqmol";
+  version = "3.2.2";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nutjunkie";
+    repo = "IQmol3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AJ5pAYHeATBZISNLmWuqbdxrrM7wuCvIN4uAXgEomGU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    libarchive
+    libGLU
+    libsForQt5.qtbase
+    libsForQt5.libqglviewer
+    libssh2
+    openbabel
+    openmesh
+    yaml-cpp
+    zlib
+  ];
+
+  postPatch =
+    let
+      openbabelLibVersion = builtins.concatStringsSep "." (
+        lib.take 3 (builtins.splitVersion openbabel.version)
+      );
+    in
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "-static-libgcc -static-libstdc++" "" \
+        --replace-fail "/usr/include/openbabel3" "${openbabel}/include/openbabel3" \
+        --replace-fail '   ''${ARCHIVE_LIBRARY}' "   LibArchive::LibArchive"
+
+      substituteInPlace src/Math/CMakeLists.txt \
+        --replace-fail "QGLViewer" "QGLViewer-qt5"
+
+      substituteInPlace src/Main/IQmolApplication.C \
+        --replace-fail "/usr/lib/openbabel/3.1.1" "${openbabel}/lib/openbabel/${openbabelLibVersion}" \
+        --replace-fail "/usr/share/openbabel" "${openbabel}/share/openbabel"
+
+      substituteInPlace src/Util/Preferences.C \
+        --replace-fail "/usr/share/iqmol" "$out/share/iqmol"
+    '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 IQmol $out/bin/iqmol
+
+    mkdir -p $out/share/iqmol
+    cd ..
+    cp -r share/* $out/share/iqmol/
+
+    install -Dm644 doc/IQmolUserGuide.pdf $out/share/doc/iqmol/IQmolUserGuide.pdf
+    install -Dm644 share/man/man7/iqmol.7.gz $out/share/man/man7/iqmol.7.gz
+    install -Dm644 resources/IQmol.png $out/share/icons/hicolor/512x512/apps/iqmol.png
+    install -Dm644 resources/IQmol.appdata.xml $out/share/metainfo/iqmol.appdata.xml
+    mkdir -p $out/share/applications
+
+    substitute resources/iqmol.desktop $out/share/applications/iqmol.desktop \
+      --replace-fail "/usr/local/bin/iqmol" "iqmol" \
+      --replace-fail "/usr/share/icons/hicolor/512x512/apps/iqmol.png" "iqmol"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Molecular builder and visualization package";
+    homepage = "https://iqmol.org/";
+    changelog = "https://github.com/nutjunkie/IQmol3/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ usu171 ];
+    mainProgram = "iqmol";
+    platforms = lib.platforms.linux;
+  };
+})
