From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plasma: add plasma-phonebook and plasma-settings
Date: Sat, 08 Nov 2025 15:48:57 +0000
Message-ID: <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
In-Reply-To: <459790@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790/commits/b4e2cfb57cbd3a060a1334c722d14b7517181540
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/plasma6.nix     |  5 +-
 pkgs/kde/default.nix                          |  3 +
 pkgs/kde/mobile/plasma-phonebook.nix          | 51 +++++++++++++
 pkgs/kde/mobile/plasma-settings.nix           | 71 +++++++++++++++++++
 4 files changed, 127 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/kde/mobile/plasma-phonebook.nix
 create mode 100644 pkgs/kde/mobile/plasma-settings.nix

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index ee2f478f40ab..404c20599228 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -526,9 +526,8 @@ in
             ktrip
             kweather
             plasma-dialer
-            # TODO: should be packaged independently, see https://plasma-mobile.org/info/
-            # plasma-phonebook
-            # plasma-settings
+            plasma-phonebook
+            plasma-settings
             qmlkonsole
             spacebar
           ]
diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index cbb0d5fff6cf..fb745ec1fcfe 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -97,6 +97,9 @@ let
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
         wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
+
+        plasma-phonebook = self.callPackage ./mobile/plasma-phonebook.nix { };
+        plasma-settings = self.callPackage ./mobile/plasma-settings.nix { };
       }
     );
 in
diff --git a/pkgs/kde/mobile/plasma-phonebook.nix b/pkgs/kde/mobile/plasma-phonebook.nix
new file mode 100644
index 000000000000..0e20aa83a5a4
--- /dev/null
+++ b/pkgs/kde/mobile/plasma-phonebook.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+
+  cmake,
+  extra-cmake-modules,
+  wrapQtAppsHook,
+
+  kcontacts,
+  kcoreaddons,
+  kirigami,
+  kirigami-addons,
+  kpeople,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma-phonebook";
+  version = "24.02.0";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "plasma-mobile";
+    repo = "plasma-phonebook";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1fTJrcI78P7vxCercC83iCCTzVgZUzKsopAlHH1WIts=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kcontacts
+    kcoreaddons
+    kirigami
+    kirigami-addons
+    kpeople
+  ];
+
+  meta = with lib; {
+    description = "Phone book for Plasma Mobile";
+    mainProgram = "plasma-phonebook";
+    homepage = "https://invent.kde.org/plasma-mobile/plasma-phonebook";
+    # https://invent.kde.org/plasma-mobile/plasma-phonebook/-/commit/3ac27760417e51c051c5dd44155c3f42dd000e4f
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ kurnevsky ];
+  };
+})
diff --git a/pkgs/kde/mobile/plasma-settings.nix b/pkgs/kde/mobile/plasma-settings.nix
new file mode 100644
index 000000000000..27f883f8ec61
--- /dev/null
+++ b/pkgs/kde/mobile/plasma-settings.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+
+  cmake,
+  extra-cmake-modules,
+  wrapQtAppsHook,
+
+  kauth,
+  kconfig,
+  kcoreaddons,
+  kdbusaddons,
+  ki18n,
+  kirigami-addons,
+  kirigami,
+  kitemmodels,
+  libselinux,
+  libsepol,
+  modemmanager-qt,
+  networkmanager-qt,
+  pcre,
+  kcmutils,
+  util-linux,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma-settings";
+  version = "25.11.0";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "plasma-mobile";
+    repo = "plasma-settings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OCOZQOkg2BHq78gmQgtMWuyMwWJRRqe/NIDlDk3M5NU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kauth
+    kconfig
+    kcoreaddons
+    kdbusaddons
+    ki18n
+    kirigami-addons
+    kirigami
+    kitemmodels
+    libselinux
+    libsepol
+    modemmanager-qt
+    networkmanager-qt
+    pcre
+    kcmutils
+    util-linux
+  ];
+
+  meta = with lib; {
+    description = "Settings application for Plasma Mobile";
+    mainProgram = "plasma-settings";
+    homepage = "https://invent.kde.org/plasma-mobile/plasma-settings";
+    # https://invent.kde.org/plasma-mobile/plasma-settings/-/commit/a59007f383308503e59498b3036e1483bca26e35
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ kurnevsky ];
+  };
+})
