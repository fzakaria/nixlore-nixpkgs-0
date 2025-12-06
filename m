From: "wenbin-liu" <liu1451242814@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] seadrive-gui: init at 3.0.18
Date: Sat, 06 Dec 2025 07:41:58 +0000
Message-ID: <468353.patch.21d814af4f2d@nixpkgs.nixlore.dev>
In-Reply-To: <468353@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353/commits/21d814af4f2dcd3fb9fd03dd44123bf3dcb061a7
X-GitHub-Login: wenbin-liu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-gui/package.nix | 74 ++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/se/seadrive-gui/package.nix

diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
new file mode 100644
index 000000000000..87a6bed2e916
--- /dev/null
+++ b/pkgs/by-name/se/seadrive-gui/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  nix-update-script,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  qt6,
+  libuuid,
+  seafile-shared,
+  jansson,
+  libsearpc,
+  seadrive-fuse,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "seadrive-gui";
+  version = "3.0.18";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seadrive-gui";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TAmLHoJmFZyGa0wMBBPBWYOOdBCiMBdVfrIBTCZ8Sig=";
+  };
+
+  # Fix cmake modernization warning.
+  # Avoid mixed use of plain signature and keyword signature
+  # for all seadrive-gui targets in target_link_libraries.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'CMAKE_MINIMUM_REQUIRED(VERSION 2.8.9)' \
+      'CMAKE_MINIMUM_REQUIRED(VERSION 3.10)'; \
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'TARGET_LINK_LIBRARIES(seadrive-gui PRIVATE Qt6::DBus)' \
+      'TARGET_LINK_LIBRARIES(seadrive-gui Qt6::DBus)'
+  '';
+
+  nativeBuildInputs = [
+    libuuid
+    pkg-config
+    cmake
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ];
+
+  buildInputs = [
+    qt6.qt5compat
+    seafile-shared
+    jansson
+    libsearpc
+    seadrive-fuse
+    qt6.qtwebengine
+  ];
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${lib.makeBinPath [ seadrive-fuse ]}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/haiwen/seadrive-gui";
+    changelog = "https://github.com/haiwen/seadrive-gui/releases/tag/v${finalAttrs.version}";
+    description = "GUI part of Seafile drive";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      wenbin-liu
+    ];
+    mainProgram = "seadrive-gui";
+  };
+})
