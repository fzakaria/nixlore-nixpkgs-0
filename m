From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisperfish: init at 0-unstable-2027-07-17
Date: Sat, 18 Apr 2026 09:44:25 +0000
Message-ID: <511123.patch.23e96a06ceee@nixpkgs.nixlore.dev>
In-Reply-To: <511123@nixpkgs.nixlore.dev>
References: <511123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511123/commits/23e96a06ceee34ce00ecc487d869df40f3e0e4bd
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisperfish/package.nix | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/wh/whisperfish/package.nix

diff --git a/pkgs/by-name/wh/whisperfish/package.nix b/pkgs/by-name/wh/whisperfish/package.nix
new file mode 100644
index 000000000000..f722152f1e27
--- /dev/null
+++ b/pkgs/by-name/wh/whisperfish/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  qt5,
+  rustPlatform,
+  protobuf,
+  buildPackages,
+  sqlcipher,
+  cmake,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "whisperfish";
+  version = "0-unstable-2026-07-16";
+
+  src = fetchFromGitLab {
+    owner = "whisperfish";
+    repo = "whisperfish";
+    rev = "99b5228701a0ad1f4140ca618af4b12bc7318be3";
+    hash = "sha256-VDiFFGRL2bYWeSL2jjr/lukWchqwnvYbN19KYyZs2mE=";
+  };
+
+  cargoHash = "sha256-esKiJomSgpzrZLuOcWi4/eg9/o5+2HtFTmQObQoYn3Q=";
+
+  env.QMAKE = "${qt5.qtbase.dev}/bin/qmake";
+
+  preBuild = ''
+    export PROTOC=${buildPackages.protobuf}/bin/protoc
+  '';
+
+  cargoBuildFlags = [ "--workspace" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    qt5.qtbase
+    qt5.wrapQtAppsHook
+    protobuf
+    cmake
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtdeclarative
+    qt5.qtimageformats
+    qt5.qtmultimedia
+    qt5.qtsvg
+    qt5.qttools
+    protobuf
+    sqlcipher
+    qt5.qtwayland
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(--unset QT_STYLE_OVERRIDE)
+  '';
+
+  meta = {
+    description = "Signal client originally for Sailfish OS";
+    homepage = "https://gitlab.com/whisperfish/whisperfish";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.onny ];
+    platforms = lib.platforms.all;
+    mainProgram = "harbour-whisperfish";
+  };
+})
