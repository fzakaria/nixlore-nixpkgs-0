From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] birdtray: move to `pkgs/by-name`
Date: Thu, 23 Oct 2025 10:13:40 +0000
Message-ID: <454840.patch.bd8890b4f813@nixpkgs.nixlore.dev>
In-Reply-To: <454840@nixpkgs.nixlore.dev>
References: <454840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454840/commits/bd8890b4f81363865a380c0c48d3f3dfdcb6728f
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/birdtray/default.nix | 52 ---------------------
 pkgs/by-name/bi/birdtray/package.nix        | 51 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 51 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/misc/birdtray/default.nix
 create mode 100644 pkgs/by-name/bi/birdtray/package.nix

diff --git a/pkgs/applications/misc/birdtray/default.nix b/pkgs/applications/misc/birdtray/default.nix
deleted file mode 100644
index ce8673ed6c09..000000000000
--- a/pkgs/applications/misc/birdtray/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-
-  cmake,
-  pkg-config,
-  qtbase,
-  qttools,
-  qtx11extras,
-}:
-
-mkDerivation rec {
-  pname = "birdtray";
-  version = "1.11.4";
-
-  src = fetchFromGitHub {
-    owner = "gyunaev";
-    repo = "birdtray";
-    rev = "v${version}";
-    sha256 = "sha256-rj8tPzZzgW0hXmq8c1LiunIX1tO/tGAaqDGJgCQda5M=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    qtbase
-    qttools
-    qtx11extras
-  ];
-
-  cmakeFlags = [
-    # CMake 4 dropped support of versions lower than 3.5,
-    # versions lower than 3.10 are deprecated.
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
-  ];
-
-  # Wayland support is broken.
-  # https://github.com/gyunaev/birdtray/issues/113#issuecomment-621742315
-  qtWrapperArgs = [ "--set QT_QPA_PLATFORM xcb" ];
-
-  meta = with lib; {
-    description = "Mail system tray notification icon for Thunderbird";
-    mainProgram = "birdtray";
-    homepage = "https://github.com/gyunaev/birdtray";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ Flakebi ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
new file mode 100644
index 000000000000..09321955a62f
--- /dev/null
+++ b/pkgs/by-name/bi/birdtray/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+
+  cmake,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "birdtray";
+  version = "1.11.4";
+
+  src = fetchFromGitHub {
+    owner = "gyunaev";
+    repo = "birdtray";
+    rev = "v${version}";
+    sha256 = "sha256-rj8tPzZzgW0hXmq8c1LiunIX1tO/tGAaqDGJgCQda5M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = with libsForQt5; [
+    qtbase
+    qttools
+    qtx11extras
+  ];
+
+  cmakeFlags = [
+    # CMake 4 dropped support of versions lower than 3.5,
+    # versions lower than 3.10 are deprecated.
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+  ];
+
+  # Wayland support is broken.
+  # https://github.com/gyunaev/birdtray/issues/113#issuecomment-621742315
+  qtWrapperArgs = [ "--set QT_QPA_PLATFORM xcb" ];
+
+  meta = with lib; {
+    description = "Mail system tray notification icon for Thunderbird";
+    mainProgram = "birdtray";
+    homepage = "https://github.com/gyunaev/birdtray";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ Flakebi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3525f46c6f9..575246f33a3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1765,8 +1765,6 @@ with pkgs;
 
   biliass = with python3.pkgs; toPythonApplication biliass;
 
-  birdtray = libsForQt5.callPackage ../applications/misc/birdtray { };
-
   charles = charles5;
   inherit (callPackages ../applications/networking/charles { })
     charles3
