From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scantailor-{advanced,universal}: move to by-name/
Date: Thu, 09 Jul 2026 21:04:50 +0000
Message-ID: <540109.patch.b84b69cf2f8a@nixpkgs.nixlore.dev>
In-Reply-To: <540109@nixpkgs.nixlore.dev>
References: <540109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540109/commits/b84b69cf2f8a6ca39d3007c8d52bac93db3f06ba
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/scantailor/advanced.nix          | 45 -------------
 .../graphics/scantailor/universal.nix         | 67 -------------------
 .../sc/scantailor-advanced/package.nix        | 45 +++++++++++++
 .../sc/scantailor-universal/package.nix       | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 112 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/applications/graphics/scantailor/advanced.nix
 delete mode 100644 pkgs/applications/graphics/scantailor/universal.nix
 create mode 100644 pkgs/by-name/sc/scantailor-advanced/package.nix
 create mode 100644 pkgs/by-name/sc/scantailor-universal/package.nix

diff --git a/pkgs/applications/graphics/scantailor/advanced.nix b/pkgs/applications/graphics/scantailor/advanced.nix
deleted file mode 100644
index d176d9f3808c..000000000000
--- a/pkgs/applications/graphics/scantailor/advanced.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libsForQt5,
-  libjpeg,
-  libpng,
-  libtiff,
-  boost,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "scantailor-advanced";
-  version = "1.0.19";
-
-  src = fetchFromGitHub {
-    owner = "vigri";
-    repo = "scantailor-advanced";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-mvoCoYdRTgXW5t8yd9Y9TOl7D3RDVwcjUv2YDUWrtRI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qttools
-  ];
-  buildInputs = [
-    libjpeg
-    libpng
-    libtiff
-    boost
-    libsForQt5.qtbase
-  ];
-
-  meta = {
-    homepage = "https://github.com/vigri/scantailor-advanced";
-    description = "Interactive post-processing tool for scanned pages (vigri's fork)";
-    mainProgram = "scantailor";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = with lib.platforms; gnu ++ linux ++ darwin;
-  };
-})
diff --git a/pkgs/applications/graphics/scantailor/universal.nix b/pkgs/applications/graphics/scantailor/universal.nix
deleted file mode 100644
index 007e9c02ed92..000000000000
--- a/pkgs/applications/graphics/scantailor/universal.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  libsForQt5,
-  zlib,
-  openjpeg,
-  libjpeg_turbo,
-  libpng,
-  libtiff,
-  boost,
-  libcanberra,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "scantailor-universal";
-  version = "0.2.14";
-
-  src = fetchFromGitHub {
-    owner = "trufanov-nok";
-    repo = "scantailor-universal";
-    rev = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-n8NbokK+U0FAuYXtjRJcxlI1XAmI4hk5zV3sF86hB/s=";
-  };
-
-  patches = [
-    # Bump CMAKE_MINIMUM_REQUIRED
-    (fetchpatch {
-      url = "https://github.com/trufanov-nok/scantailor-universal/commit/f90b1c6bb2954ca5c4d0c5b310f359c522fe538c.patch?full_index=1";
-      hash = "sha256-c/mynpM4XNbQ6TcxzZvwwujnfwwA1TPogNU9393gcY4=";
-    })
-    # Remove outdated CMP0043 policy
-    (fetchpatch {
-      url = "https://github.com/trufanov-nok/scantailor-universal/commit/248fdf0fc2dc014d76d4ec9e27a7ad340ff7aaf5.patch?full_index=1";
-      hash = "sha256-xK0hNr6YHgMK4fghc07CTRwcsizTsnGSdDwqcUf9wsY=";
-    })
-
-  ];
-
-  buildInputs = [
-    libsForQt5.qtbase
-    zlib
-    libjpeg_turbo
-    libpng
-    libtiff
-    boost
-    libcanberra
-    openjpeg
-  ];
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qttools
-  ];
-
-  meta = {
-    description = "Interactive post-processing tool for scanned pages";
-    homepage = "https://github.com/trufanov-nok/scantailor";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ unclamped ];
-    platforms = lib.platforms.unix;
-    mainProgram = "scantailor-universal-cli";
-  };
-})
diff --git a/pkgs/by-name/sc/scantailor-advanced/package.nix b/pkgs/by-name/sc/scantailor-advanced/package.nix
new file mode 100644
index 000000000000..d176d9f3808c
--- /dev/null
+++ b/pkgs/by-name/sc/scantailor-advanced/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+  libjpeg,
+  libpng,
+  libtiff,
+  boost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scantailor-advanced";
+  version = "1.0.19";
+
+  src = fetchFromGitHub {
+    owner = "vigri";
+    repo = "scantailor-advanced";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-mvoCoYdRTgXW5t8yd9Y9TOl7D3RDVwcjUv2YDUWrtRI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+  ];
+  buildInputs = [
+    libjpeg
+    libpng
+    libtiff
+    boost
+    libsForQt5.qtbase
+  ];
+
+  meta = {
+    homepage = "https://github.com/vigri/scantailor-advanced";
+    description = "Interactive post-processing tool for scanned pages (vigri's fork)";
+    mainProgram = "scantailor";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = with lib.platforms; gnu ++ linux ++ darwin;
+  };
+})
diff --git a/pkgs/by-name/sc/scantailor-universal/package.nix b/pkgs/by-name/sc/scantailor-universal/package.nix
new file mode 100644
index 000000000000..007e9c02ed92
--- /dev/null
+++ b/pkgs/by-name/sc/scantailor-universal/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  libsForQt5,
+  zlib,
+  openjpeg,
+  libjpeg_turbo,
+  libpng,
+  libtiff,
+  boost,
+  libcanberra,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scantailor-universal";
+  version = "0.2.14";
+
+  src = fetchFromGitHub {
+    owner = "trufanov-nok";
+    repo = "scantailor-universal";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-n8NbokK+U0FAuYXtjRJcxlI1XAmI4hk5zV3sF86hB/s=";
+  };
+
+  patches = [
+    # Bump CMAKE_MINIMUM_REQUIRED
+    (fetchpatch {
+      url = "https://github.com/trufanov-nok/scantailor-universal/commit/f90b1c6bb2954ca5c4d0c5b310f359c522fe538c.patch?full_index=1";
+      hash = "sha256-c/mynpM4XNbQ6TcxzZvwwujnfwwA1TPogNU9393gcY4=";
+    })
+    # Remove outdated CMP0043 policy
+    (fetchpatch {
+      url = "https://github.com/trufanov-nok/scantailor-universal/commit/248fdf0fc2dc014d76d4ec9e27a7ad340ff7aaf5.patch?full_index=1";
+      hash = "sha256-xK0hNr6YHgMK4fghc07CTRwcsizTsnGSdDwqcUf9wsY=";
+    })
+
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    zlib
+    libjpeg_turbo
+    libpng
+    libtiff
+    boost
+    libcanberra
+    openjpeg
+  ];
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+  ];
+
+  meta = {
+    description = "Interactive post-processing tool for scanned pages";
+    homepage = "https://github.com/trufanov-nok/scantailor";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ unclamped ];
+    platforms = lib.platforms.unix;
+    mainProgram = "scantailor-universal-cli";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..d2e29633d1fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9450,10 +9450,6 @@ with pkgs;
 
   rusty-psn-gui = rusty-psn.override { withGui = true; };
 
-  scantailor-advanced = callPackage ../applications/graphics/scantailor/advanced.nix { };
-
-  scantailor-universal = callPackage ../applications/graphics/scantailor/universal.nix { };
-
   sweethome3d = recurseIntoAttrs (
     (callPackage ../applications/misc/sweethome3d { })
     // (callPackage ../applications/misc/sweethome3d/editors.nix {
