From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kwi: init at 0.2.0
Date: Sun, 01 Nov 2026 21:45:00 +0000
Message-ID: <581960.patch.edbbbf77ce7b@nixpkgs.nixlore.dev>
In-Reply-To: <581960@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960/commits/edbbbf77ce7bccadd8b5b2fd7f0b38d79e92c8b0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwi/package.nix | 80 +++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/kw/kwi/package.nix

diff --git a/pkgs/by-name/kw/kwi/package.nix b/pkgs/by-name/kw/kwi/package.nix
new file mode 100644
index 000000000000..8e9b01d665e7
--- /dev/null
+++ b/pkgs/by-name/kw/kwi/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  pkg-config,
+  cmake,
+  ninja,
+
+  kdePackages,
+  libghostty-vt,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kwi";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kwi/${finalAttrs.version}/kwi-${finalAttrs.version}.tar.xz";
+    hash = "sha256-z35/hSx4r/dtVaZQZJNi5Jg7dFfgTF/LCFrsxYCnrsY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  doCheck = false; # Requires dbus with a session.conf
+  doInstallCheck = true;
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ]
+  ++ (with kdePackages; [
+    wrapQtAppsHook
+  ]);
+
+  buildInputs = [
+    libghostty-vt
+  ]
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    kdbusaddons
+    kio
+    kirigami
+    kirigami-addons
+    kirigami-app-components
+    knotifications
+    kparts
+    kpty
+    kwindowsystem
+    kxmlgui
+    qtquick3d
+  ]);
+
+  meta = {
+    description = "Modern and fast terminal for KDE Plasma and other desktops";
+    homepage = "https://apps.kde.org/kwi/";
+    changelog = "https://apps.kde.org/kwi/#${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      (AND [
+        # libs
+        (OR [
+          lgpl21Only
+          lgpl3Only
+          lgpl3Plus # KDE-Accepted-LGPL
+        ])
+        # app
+        (OR [
+          gpl2Only
+          gpl3Only
+          gpl3Plus # KDE-Accepted-GPL
+        ])
+      ]);
+    maintainers = with lib.maintainers; [ sandarukasa ];
+    mainProgram = "kwi";
+    platforms = lib.intersectLists libghostty-vt.meta.platforms kdePackages.kwindowsystem.meta.platforms; # crude approximation
+  };
+})
