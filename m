From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] pipecontrol: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:54 +0000
Message-ID: <453254.patch.52fff94153e4@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/52fff94153e4ed5154a214ec02260fffca7b32a8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pipecontrol/default.nix             | 51 -------------------
 pkgs/by-name/pi/pipecontrol/package.nix       | 47 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/audio/pipecontrol/default.nix
 create mode 100644 pkgs/by-name/pi/pipecontrol/package.nix

diff --git a/pkgs/applications/audio/pipecontrol/default.nix b/pkgs/applications/audio/pipecontrol/default.nix
deleted file mode 100644
index 2c29dd4b2ccb..000000000000
--- a/pkgs/applications/audio/pipecontrol/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pipewire,
-  cmake,
-  extra-cmake-modules,
-  wrapQtAppsHook,
-  qtbase,
-  qttools,
-  kirigami2,
-  kcoreaddons,
-  ki18n,
-  qtquickcontrols2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pipecontrol";
-  version = "0.2.12";
-
-  src = fetchFromGitHub {
-    owner = "portaloffreedom";
-    repo = "pipecontrol";
-    rev = "v${version}";
-    sha256 = "sha256-WvQFmoEaxnkI61wPldSnMAoPAxNtI399hdHb/9bkPqc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-    qttools
-  ];
-
-  buildInputs = [
-    pipewire
-    qtbase
-    kirigami2
-    kcoreaddons
-    ki18n
-    qtquickcontrols2
-  ];
-
-  meta = with lib; {
-    description = "Pipewire control GUI program in Qt (Kirigami2)";
-    mainProgram = "pipecontrol";
-    homepage = "https://github.com/portaloffreedom/pipecontrol";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ tilcreator ];
-  };
-}
diff --git a/pkgs/by-name/pi/pipecontrol/package.nix b/pkgs/by-name/pi/pipecontrol/package.nix
new file mode 100644
index 000000000000..7dbdf94f9fd3
--- /dev/null
+++ b/pkgs/by-name/pi/pipecontrol/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pipewire,
+  cmake,
+  extra-cmake-modules,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pipecontrol";
+  version = "0.2.12";
+
+  src = fetchFromGitHub {
+    owner = "portaloffreedom";
+    repo = "pipecontrol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WvQFmoEaxnkI61wPldSnMAoPAxNtI399hdHb/9bkPqc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+  ];
+
+  buildInputs = [
+    pipewire
+  ]
+  ++ (with libsForQt5; [
+    qtbase
+    kirigami2
+    kcoreaddons
+    ki18n
+    qtquickcontrols2
+  ]);
+
+  meta = {
+    description = "Pipewire control GUI program in Qt (Kirigami2)";
+    mainProgram = "pipecontrol";
+    homepage = "https://github.com/portaloffreedom/pipecontrol";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tilcreator ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58e1df9f9952..8e6fe706bbc1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3741,8 +3741,6 @@ with pkgs;
     percona-xtrabackup
     ;
 
-  pipecontrol = libsForQt5.callPackage ../applications/audio/pipecontrol { };
-
   pulumiPackages = recurseIntoAttrs pulumi.pkgs;
 
   pulumi-bin = callPackage ../tools/admin/pulumi-bin { };
