From: "Usu171" <usu171@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iqmol: init at 3.2.2
Date: Wed, 20 May 2026 05:48:11 +0000
Message-ID: <522147.patch.0166e143127c@nixpkgs.nixlore.dev>
In-Reply-To: <522147@nixpkgs.nixlore.dev>
References: <522147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522147/commits/0166e143127c87d26f2227187c2314995ffe3435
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
index 000000000000..568e40ed714c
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
+  libsForQt5,
+  libGLU,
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
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nutjunkie";
+    repo = "IQmol3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5W1EvUeG7VKCBoVy6J+a2CfBAaAda1spoI2B5zm1P/0=";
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
+    libsForQt5.qtbase
+    libsForQt5.libqglviewer
+    libGLU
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
+        --replace-fail "-static-libgcc -static-libstdc++" ""
+
+       substituteInPlace CMakeLists.txt \
+         --replace-fail "/usr/include/openbabel3" "${openbabel}/include/openbabel3" \
+         --replace-fail '   ''${ARCHIVE_LIBRARY}' "   LibArchive::LibArchive"
+
+       substituteInPlace src/Math/CMakeLists.txt \
+         --replace-fail "QGLViewer" "QGLViewer-qt5"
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
+    cp -r $src/share/* $out/share/iqmol/
+
+    install -Dm644 $src/doc/IQmolUserGuide.pdf $out/share/doc/iqmol/IQmolUserGuide.pdf
+    install -Dm644 $src/share/man/man7/iqmol.7.gz $out/share/man/man7/iqmol.7.gz
+    install -Dm644 $src/resources/IQmol.png $out/share/icons/hicolor/512x512/apps/iqmol.png
+    install -Dm644 $src/resources/IQmol.appdata.xml $out/share/metainfo/iqmol.appdata.xml
+    mkdir -p $out/share/applications
+
+    substitute $src/resources/iqmol.desktop $out/share/applications/iqmol.desktop \
+      --replace-fail "/usr/local/bin/iqmol" "iqmol" \
+      --replace-fail "/usr/share/icons/hicolor/512x512/apps/iqmol.png" "iqmol"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A molecular builder and visualization package";
+    homepage = "https://github.com/nutjunkie/IQmol3";
+    changelog = "https://github.com/nutjunkie/IQmol3/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ usu171 ];
+    mainProgram = "iqmol";
+    platforms = lib.platforms.linux;
+  };
+})
