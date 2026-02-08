From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kontainer: init at 1.3.0
Date: Sun, 08 Feb 2026 06:31:26 +0000
Message-ID: <488226.patch.3c69b6c54e77@nixpkgs.nixlore.dev>
In-Reply-To: <488226@nixpkgs.nixlore.dev>
References: <488226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488226/commits/3c69b6c54e778fdf405225569b0bccd6b2d860ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9211fc85e2a2fa487ad5d333fa524b68a74f1829)
---
 pkgs/by-name/ko/kontainer/package.nix | 82 +++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ko/kontainer/package.nix

diff --git a/pkgs/by-name/ko/kontainer/package.nix b/pkgs/by-name/ko/kontainer/package.nix
new file mode 100644
index 000000000000..55730d3baa42
--- /dev/null
+++ b/pkgs/by-name/ko/kontainer/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  qt6,
+  kdePackages,
+  nix-update-script,
+  git,
+  distrobox,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kontainer";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "DenysMb";
+    repo = "Kontainer";
+    tag = finalAttrs.version;
+    hash = "sha256-fHXpbQyNEX7jO+v81dVhGodlJ4OrbPn53mgAJbCiyWw=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "ecm_find_qmlmodule(org.kde.kirigami REQUIRED)" "ecm_find_qmlmodule(org.kde.kirigami)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        distrobox
+      ]
+    }"
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    kdePackages.kirigami
+    kdePackages.kirigami-addons
+    kdePackages.ki18n
+    kdePackages.kcoreaddons
+    kdePackages.qqc2-desktop-style
+    kdePackages.kiconthemes
+    kdePackages.kio
+    git
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage Distrobox containers";
+    longDescription = ''
+      Kontainer is a graphical user interface (GUI) application built with KDE Kirigami that provides a user-friendly way to manage Distrobox containers.
+
+      *Container Management*: Create new containers from various Linux distributions, delete existing containers, upgrade containers and list and view all containers.
+
+      *Terminal Integration*: Open terminal sessions inside containers using the system default terminal emulator and execute commands within containers.
+
+      *Package Management*: Install package files inside containers and automatic detection of appropriate package managers based on container distribution.
+
+      *Desktop Integration*: Generate desktop shortcuts for containers, full integration with the host system through Distrobox and color-coded container listing based on distribution.
+    '';
+    homepage = "https://github.com/DenysMb/Kontainer";
+    changelog = "https://github.com/DenysMb/Kontainer/releases/tag/${finalAttrs.version}";
+    mainProgram = "kontainer";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      griffi-gh
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
