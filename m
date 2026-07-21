From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkward: init at 0.8.3
Date: Tue, 21 Jul 2026 01:33:45 +0000
Message-ID: <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
In-Reply-To: <544035@nixpkgs.nixlore.dev>
References: <544035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544035/commits/89865e0e311194a442221d528d79a63b6a62463a
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkward/package.nix | 111 +++++++++++++++++++++++++++++
 1 file changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/rk/rkward/package.nix

diff --git a/pkgs/by-name/rk/rkward/package.nix b/pkgs/by-name/rk/rkward/package.nix
new file mode 100644
index 000000000000..4523a219b95f
--- /dev/null
+++ b/pkgs/by-name/rk/rkward/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  gettext,
+  rWrapper,
+  rPackages,
+  pandoc,
+  kdePackages,
+  qt6,
+  kdsingleapplication,
+  shared-mime-info,
+  rEnv ? rWrapper.override {
+    packages = with rPackages; [
+      R2HTML
+      rmarkdown
+    ];
+  },
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rkward";
+  version = "0.8.3";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/rkward/${finalAttrs.version}/rkward-${finalAttrs.version}.tar.gz";
+    hash = "sha256-QNKmtt3HfLImzNlwNzUCNcoS06Qi8xsfmuPAG+Qn9eU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    shared-mime-info
+    kdePackages.extra-cmake-modules
+    gettext
+    kdePackages.kdoctools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    rEnv
+    kdePackages.qtbase
+    kdePackages.qtdeclarative
+    kdePackages.qtwebengine
+    kdePackages.qtwebview
+    kdePackages.qtsvg
+    kdePackages.breeze-icons
+    kdePackages.karchive
+    kdePackages.kcompletion
+    kdePackages.kconfig
+    kdePackages.kconfigwidgets
+    kdePackages.kcoreaddons
+    kdePackages.kcrash
+    kdePackages.ki18n
+    kdePackages.kio
+    kdePackages.kjobwidgets
+    kdePackages.knotifications
+    kdePackages.kparts
+    kdePackages.kservice
+    kdePackages.ktexteditor
+    kdePackages.kwidgetsaddons
+    kdePackages.kwindowsystem
+    kdePackages.kxmlgui
+    kdsingleapplication
+  ];
+
+  cmakeFlags = [
+    "-DDLOPEN_RLIB=OFF"
+    "-DR_EXECUTABLE=${lib.getExe rEnv}"
+  ];
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ pandoc ]}"
+    # Also missing KBibTeX as runtime dep, but it's deprecated in NixOS
+  ];
+
+  meta = {
+    description = "Easily extensible and easy-to-use IDE/GUI for R";
+    longDescription = ''
+      RKWard aims to become an easy to use, transparent frontend to R,
+      a powerful system for statistical computation and graphics.
+      Besides a convenient GUI for the most important statistical functions,
+      future versions will also provide seamless integration with an office-suite.
+    '';
+    homepage = "https://rkward.kde.org/";
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Plus
+        (AND [
+          gpl2Plus
+          lgpl21Plus
+          mit
+          bsd3
+          cc0
+          fdl12Plus
+        ])
+      ];
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    mainProgram = "rkward";
+    platforms = lib.platforms.linux;
+  };
+})
