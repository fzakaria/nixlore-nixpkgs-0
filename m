From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-login-manager: init at 6.6.0
Date: Tue, 17 Feb 2026 16:58:08 +0000
Message-ID: <491439.patch.4c48f4fb5d2e@nixpkgs.nixlore.dev>
In-Reply-To: <491439@nixpkgs.nixlore.dev>
References: <491439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491439/commits/4c48f4fb5d2ee4db0bddda69d7217cb00566aa3d
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plasma-login-manager/package.nix       | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-login-manager/package.nix

diff --git a/pkgs/by-name/pl/plasma-login-manager/package.nix b/pkgs/by-name/pl/plasma-login-manager/package.nix
new file mode 100644
index 000000000000..3ec5489e73a3
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-login-manager/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  pkg-config,
+
+  kdePackages,
+}:
+stdenv.mkDerivation rec {
+  pname = "plasma-login-manager";
+  version = "6.6.0";
+
+  src = fetchFromGitHub {
+    owner = "KDE";
+    repo = "plasma-login-manager";
+    tag = "v${version}";
+    hash = "sha256-yKdXqe9TnyBo0pjjaYSUJ1MxMqepTuMe3GfadMiKUoM=";
+  };
+
+  buildInputs = with kdePackages; [
+    extra-cmake-modules
+    qtbase
+    qtdeclarative
+    qttools
+    ki18n
+    kcmutils
+    kconfig
+    kdbusaddons
+    kio
+    kwindowsystem
+    kauth
+    kpackage
+    kscreen
+    layer-shell-qt
+    libxau
+
+    # systemd libs ?
+    # unclear if systemd itself is needed as well
+    systemdLibs
+
+    # LibKWorkspace ?
+    plasma-workspace
+
+    # LibKLookAndFeel ?
+    plasma-integration
+
+    # FIXME: need to find PlasmaQuick and probably pam
+  ];
+
+  nativeBuildInputs = [
+    kdePackages.wrapQtAppsHook
+    cmake
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "KDE Plasma Login Manager";
+    homepage = "https://github.com/KDE/plasma-login-manager";
+    license = with licenses; [
+      gpl2
+      cc-by-30
+    ];
+    maintainers = [ maintainers.justdeeevin ];
+    # TODO: mainProgram
+    platforms = platforms.linux;
+  };
+}
