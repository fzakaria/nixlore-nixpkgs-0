From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] kdePackages.aerothemeplasma: init at 6.7.0-unstable-2026-08-22
Date: Sat, 05 Sep 2026 10:45:36 +0000
Message-ID: <560156.patch.154e4a84608f@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/154e4a84608f2835e61787f2e79f2c02de75a8b4
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |   1 +
 .../third-party/aerothemeplasma/default.nix   | 265 ++++++++++++++++++
 .../disable-system-cursor-helper.patch        |  32 +++
 3 files changed, 298 insertions(+)
 create mode 100644 pkgs/kde/third-party/aerothemeplasma/default.nix
 create mode 100644 pkgs/kde/third-party/aerothemeplasma/disable-system-cursor-helper.patch

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 3b481a23d166..4c79e7f8cec3 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -91,6 +91,7 @@ let
         polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 { };
         pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
 
+        aerothemeplasma = self.callPackage ./third-party/aerothemeplasma { };
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
         karousel = self.callPackage ./third-party/karousel { };
diff --git a/pkgs/kde/third-party/aerothemeplasma/default.nix b/pkgs/kde/third-party/aerothemeplasma/default.nix
new file mode 100644
index 000000000000..120cfb68650e
--- /dev/null
+++ b/pkgs/kde/third-party/aerothemeplasma/default.nix
@@ -0,0 +1,265 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  attica,
+  breeze-icons,
+  cmake,
+  extra-cmake-modules,
+  kauth,
+  kcmutils,
+  kconfig,
+  kcoreaddons,
+  kcrash,
+  kdbusaddons,
+  kglobalaccel,
+  kguiaddons,
+  ki18n,
+  kiconthemes,
+  kio,
+  kirigami,
+  kirigami-addons,
+  kitemmodels,
+  knewstuff,
+  knotifications,
+  knotifyconfig,
+  kpackage,
+  krunner,
+  kstatusnotifieritem,
+  ksvg,
+  kwidgetsaddons,
+  kwin,
+  kwindowsystem,
+  kxmlgui,
+  libksysguard,
+  libplasma,
+  pkg-config,
+  plasma-activities,
+  plasma-activities-stats,
+  plasma-desktop,
+  plasma-integration,
+  plasma-nm,
+  plasma-pa,
+  plasma-wayland-protocols,
+  plasma-workspace,
+  plasma5support,
+  qqc2-desktop-style,
+  qt5compat,
+  qtbase,
+  qtdeclarative,
+  qtmultimedia,
+  qtstyleplugin-kvantum,
+  qtsvg,
+  qtvirtualkeyboard,
+  qtwayland,
+  sonnet,
+  wayland,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation {
+  __structuredAttrs = true;
+
+  pname = "aerothemeplasma";
+  version = "6.7.0-unstable-2026-08-22";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "aeroshell-desktop";
+      repo = "aerothemeplasma";
+      rev = "afaaa49dad2a9fc894e44e05caf2d5be75f85061";
+      hash = "sha256-l4QaCvka8LzKnx8y4/BFbNZnPKd2LVzaTIIKe1qZpFY=";
+      name = "aerothemeplasma";
+    })
+    # The plasmoids import aeroshell-workspace's QML modules, so package both sources
+    (fetchFromGitHub {
+      owner = "aeroshell-desktop";
+      repo = "aeroshell-workspace";
+      rev = "00a39ba08f3b9441b0883f1b82fc4e7e9e6a44b7";
+      hash = "sha256-UGT+MaFwSgLzacdwZTLhaxW5qhaSVa6ZFE6F4XCaHbE=";
+      name = "aeroshell-workspace";
+    })
+  ];
+  sourceRoot = "aerothemeplasma";
+
+  # NixOS owns /usr/share/icons/default, so disable the helper that writes there
+  patches = [ ./disable-system-cursor-helper.patch ];
+
+  postPatch = ''
+    substituteInPlace plasma/sddm/login-sessions/startatp.cmake plasma/sddm/login-sessions/startatp-wayland.cmake \
+      --replace-fail "/etc/xdg/aerothemeplasma" "$out/etc/xdg/aerothemeplasma"
+    substituteInPlace plasma/sddm/login-sessions/startatp.cmake plasma/sddm/login-sessions/startatp-wayland.cmake \
+      --replace-fail "kreadconfig6" "${lib.getExe' kconfig "kreadconfig6"}"
+    substituteInPlace plasma/sddm/login-sessions/startatp.cmake \
+      --replace-fail "startplasma-x11" "${lib.getBin plasma-workspace}/bin/startplasma-x11"
+    substituteInPlace plasma/sddm/login-sessions/startatp-wayland.cmake \
+      --replace-fail '@CMAKE_INSTALL_FULL_LIBEXECDIR@/plasma-dbus-run-session-if-needed' \
+        "${plasma-workspace}/libexec/plasma-dbus-run-session-if-needed" \
+      --replace-fail "\''${CMAKE_INSTALL_FULL_BINDIR}/startplasma-wayland" \
+        "${lib.getBin plasma-workspace}/bin/startplasma-wayland"
+    substituteInPlace misc/xdg/autostart/x-atpootb.desktop \
+      --replace-fail "/usr/bin/atpootb" "$out/bin/atpootb-autostart"
+    substituteInPlace plasma/atpootb/src/app.h \
+      --replace-fail "/usr/share/aerothemeplasma" "$out/share/aerothemeplasma"
+    substituteInPlace plasma/atpootb/src/app.cpp \
+      --replace-fail '"plasma-apply-lookandfeel"' \
+        '"${lib.getExe' plasma-workspace "plasma-apply-lookandfeel"}"' \
+      --replace-fail '"plasma-apply-cursortheme"' \
+        '"${lib.getExe' plasma-workspace "plasma-apply-cursortheme"}"' \
+      --replace-fail '"kvantummanager"' \
+        '"${lib.getExe' qtstyleplugin-kvantum "kvantummanager"}"'
+    substituteInPlace plasma/atpootb/src/CMakeLists.txt \
+      --replace-fail "\''${CMAKE_INSTALL_PREFIX}/share/dbus-1/interfaces/org.kde.kwin.Effects.xml" \
+        "${kwin}/share/dbus-1/interfaces/org.kde.kwin.Effects.xml"
+    substituteInPlace plasma/shells/io.gitgud.wackyideas.desktop/contents/views/DesktopEditMode.qml \
+      --replace-fail "/usr/share/sddm/themes/sddm-theme-mod" "$out/share/sddm/themes/sddm-theme-mod"
+    substituteInPlace misc/xdg/kscreenlockerrc \
+      --replace-fail "/usr/share/sddm/themes/sddm-theme-mod/bgtexture.jpg" \
+        "$out/share/sddm/themes/sddm-theme-mod/background"
+    substituteInPlace misc/xdg/kcm-about-distrorc \
+      --replace-fail "/usr/share/aerothemeplasma/branding/kcminfo.png" \
+        "$out/share/aerothemeplasma/branding/kcminfo.png"
+    sed -i \
+      -e 's/^        PlasmaQuick$/        Plasma::PlasmaQuick/' \
+      -e 's/^        Plasma$/        Plasma::Plasma/' \
+      plasma/plasmoids/src/sevenstart_src/src/CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    attica
+    kauth
+    kcmutils
+    kconfig
+    kcoreaddons
+    kcrash
+    kdbusaddons
+    kglobalaccel
+    kguiaddons
+    ki18n
+    kiconthemes
+    kio
+    kirigami
+    kirigami-addons
+    kitemmodels
+    knewstuff
+    knotifications
+    knotifyconfig
+    kpackage
+    krunner
+    kstatusnotifieritem
+    ksvg
+    kwidgetsaddons
+    kwin
+    kwindowsystem
+    kxmlgui
+    libksysguard
+    libplasma
+    plasma-activities
+    plasma-activities-stats
+    plasma-desktop
+    plasma-nm
+    plasma-pa
+    plasma-wayland-protocols
+    plasma-workspace
+    plasma5support
+    qqc2-desktop-style
+    qt5compat
+    qtbase
+    qtdeclarative
+    qtmultimedia
+    qtstyleplugin-kvantum
+    qtsvg
+    qtvirtualkeyboard
+    qtwayland
+    sonnet
+    wayland
+  ];
+
+  doCheck = true;
+
+  env.QT_QPA_PLATFORM = "offscreen";
+
+  nativeCheckInputs = [
+    breeze-icons
+    plasma-integration
+  ];
+
+  preCheck = ''
+    export HOME="$TMPDIR"
+    export QT_PLUGIN_PATH="${plasma-integration}/${qtbase.qtPluginPrefix}''${QT_PLUGIN_PATH:+:$QT_PLUGIN_PATH}"
+    export QT_QPA_PLATFORMTHEME=kde
+    export QT_QPA_SYSTEM_ICON_THEME=breeze
+    export XDG_DATA_DIRS="${breeze-icons}/share''${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
+  '';
+
+  postInstall = ''
+    # INSTALL_X11_COMPONENTS omits the main package, so add only its session files
+    install -Dm755 ../plasma/sddm/login-sessions/startatp.cmake $out/bin/startatp
+    mkdir -p $out/share/xsessions
+    substitute ../plasma/sddm/login-sessions/aerothemeplasmax11.desktop.cmake \
+      $out/share/xsessions/aerothemeplasmax11.desktop \
+      --replace-fail "\''${CMAKE_INSTALL_FULL_BINDIR}" "$out/bin"
+
+    # XDG autostart is shared by all sessions, so run setup only in AeroThemePlasma
+    cat > $out/bin/atpootb-autostart <<EOF
+    #!${stdenv.shell}
+    [ "\$PLASMA_DEFAULT_SHELL" = "io.gitgud.wackyideas.desktop" ] || exit 0
+    exec "$out/bin/atpootb" "\$@"
+    EOF
+    chmod +x $out/bin/atpootb-autostart
+
+    cmake -S ../../aeroshell-workspace -B build-workspace \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DCMAKE_INSTALL_PREFIX=$out \
+      -DKDE_INSTALL_SYSCONFDIR=$out/etc \
+      -DKDE_INSTALL_QMLDIR=$out/${qtbase.qtQmlPrefix} \
+      -DBUILD_TESTING=OFF
+    cmake --build build-workspace -j$NIX_BUILD_CORES
+    cmake --install build-workspace
+  '';
+
+  postFixup = ''
+    wrapQtApp "$out/bin/startatp"
+    wrapQtApp "$out/bin/startatp-wayland"
+  '';
+
+  passthru = {
+    providedSessions = [
+      "aerothemeplasma"
+      "aerothemeplasmax11"
+    ];
+    shellId = "io.gitgud.wackyideas.desktop";
+  };
+
+  meta = {
+    description = "An alternative shell for KDE Plasma that aims to replicate the look and feel of Windows 7";
+    longDescription = ''
+      This is a project which aims to recreate the look and feel of Windows 7
+      as much as possible on KDE Plasma, whilst adapting the design to fit in
+      with modern features provided by KDE Plasma and Linux.
+    '';
+    homepage = "https://gitgud.io/aeroshell/atp/aerothemeplasma";
+    license = with lib.licenses; [
+      agpl3Only
+      bsd2
+      bsd3
+      gpl2Only
+      gpl2Plus
+      gpl3Only
+      lgpl2Plus
+      lgpl21Only
+      lgpl21Plus
+      lgpl3Only
+      mit
+    ];
+    maintainers = with lib.maintainers; [ aaravrav ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/kde/third-party/aerothemeplasma/disable-system-cursor-helper.patch b/pkgs/kde/third-party/aerothemeplasma/disable-system-cursor-helper.patch
new file mode 100644
index 000000000000..bf4c96817f89
--- /dev/null
+++ b/pkgs/kde/third-party/aerothemeplasma/disable-system-cursor-helper.patch
@@ -0,0 +1,32 @@
+diff --git a/plasma/atpootb/CMakeLists.txt b/plasma/atpootb/CMakeLists.txt
+index 12c8397..ab89682 100644
+--- a/plasma/atpootb/CMakeLists.txt
++++ b/plasma/atpootb/CMakeLists.txt
+@@ -53,11 +53,3 @@ qt_policy(SET QTP0001 NEW)
+ ecm_find_qmlmodule(org.kde.kirigamiaddons.formcard 1.0)
+-
+-kauth_install_actions(io.gitgud.wackyideas.ootb kauth.actions)
+-
+-add_executable(ootbcursor_authhelper src/ootbauthhelper.cpp src/ootbauthhelper.h)
+-target_link_libraries(ootbcursor_authhelper KF6::AuthCore KF6::ConfigCore KF6::I18n Qt6::DBus Qt6::Core)
+-
+-install(TARGETS ootbcursor_authhelper DESTINATION ${KAUTH_HELPER_INSTALL_DIR})
+-kauth_install_helper_files(ootbcursor_authhelper io.gitgud.wackyideas.ootb root)
+-
++
+ add_subdirectory(src)
+diff --git a/plasma/atpootb/src/contents/ui/Main.qml b/plasma/atpootb/src/contents/ui/Main.qml
+index 30a94b5..b7b6abf 100644
+--- a/plasma/atpootb/src/contents/ui/Main.qml
++++ b/plasma/atpootb/src/contents/ui/Main.qml
+@@ -301,9 +301,9 @@ Rectangle {
+             }
+         }
+         Component.onCompleted: {
++            cursorAction.parent = null;
+             if(!KAUTH_ACTIONS_QML) {
+                 sddmAction.parent = null;
+-                cursorAction.parent = null;
+             }
+         }
+     }
