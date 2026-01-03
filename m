From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quaternion: 0.0.96.1 -> 0.0.97.1, move to by-name, fix build
Date: Sat, 03 Jan 2026 01:45:30 +0000
Message-ID: <476464.patch.010f412c0f22@nixpkgs.nixlore.dev>
In-Reply-To: <476464@nixpkgs.nixlore.dev>
References: <476464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476464/commits/010f412c0f225014b52a704b112e26227ddc3f5e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/quaternion/default.nix | 77 -------------------
 pkgs/by-name/qu/quaternion/package.nix        | 60 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 -
 3 files changed, 60 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/quaternion/default.nix
 create mode 100644 pkgs/by-name/qu/quaternion/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/quaternion/default.nix b/pkgs/applications/networking/instant-messengers/quaternion/default.nix
deleted file mode 100644
index e275452c9b9e..000000000000
--- a/pkgs/applications/networking/instant-messengers/quaternion/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtquickcontrols2 ? null, # only a separate package on qt5
-  qtkeychain,
-  qtmultimedia,
-  qttools,
-  libquotient,
-  libsecret,
-  olm,
-}:
-
-let
-  inherit (lib) cmakeBool;
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "quaternion";
-  version = "0.0.96.1";
-
-  src = fetchFromGitHub {
-    owner = "quotient-im";
-    repo = "Quaternion";
-    rev = finalAttrs.version;
-    hash = "sha256-lRCSEb/ldVnEv6z0moU4P5rf0ssKb9Bw+4QEssLjuwI=";
-  };
-
-  buildInputs = [
-    libquotient
-    libsecret
-    olm
-    qtbase
-    qtkeychain
-    qtmultimedia
-    qtquickcontrols2
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  # qt6 needs UTF
-  env.LANG = "C.UTF-8";
-
-  cmakeFlags = [
-    # drop this from 0.0.97 onwards as it will be qt6 only
-    (cmakeBool "BUILD_WITH_QT6" ((lib.versions.major qtbase.version) == "6"))
-  ];
-
-  postInstall =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/Applications
-        mv $out/bin/quaternion.app $out/Applications
-        rmdir $out/bin || :
-      ''
-    else
-      ''
-        substituteInPlace $out/share/applications/com.github.quaternion.desktop \
-          --replace 'Exec=quaternion' "Exec=$out/bin/quaternion"
-      '';
-
-  meta = {
-    description = "Cross-platform desktop IM client for the Matrix protocol";
-    mainProgram = "quaternion";
-    homepage = "https://matrix.org/ecosystem/clients/quaternion/";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    inherit (qtbase.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/qu/quaternion/package.nix b/pkgs/by-name/qu/quaternion/package.nix
new file mode 100644
index 000000000000..209c96528916
--- /dev/null
+++ b/pkgs/by-name/qu/quaternion/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  libsecret,
+  olm,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "quaternion";
+  version = "0.0.97.1";
+
+  src = fetchFromGitHub {
+    owner = "quotient-im";
+    repo = "Quaternion";
+    tag = finalAttrs.version;
+    hash = "sha256-Dn4E3mTqcNK88PNraL+qR1gREob5j7s3Qf8XAaTNSJg=";
+  };
+
+  buildInputs = [
+    kdePackages.libquotient
+    libsecret
+    olm
+    qt6.qtbase
+    kdePackages.qtkeychain
+    qt6.qtmultimedia
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  env.LANG = "C.UTF-8";
+
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications
+        mv $out/bin/quaternion.app $out/Applications
+        rmdir $out/bin || :
+      ''
+    else
+      ''
+        substituteInPlace $out/share/applications/io.github.quotient_im.Quaternion.desktop \
+          --replace-fail 'Exec=quaternion' "Exec=$out/bin/quaternion"
+      '';
+
+  meta = {
+    description = "Cross-platform desktop IM client for the Matrix protocol";
+    mainProgram = "quaternion";
+    homepage = "https://matrix.org/ecosystem/clients/quaternion/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b904a8bd18aa..654acbe0c198 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1670,9 +1670,6 @@ with pkgs;
     charles5
     ;
 
-  quaternion =  qt6Packages.callPackage ../applications/networking/instant-messengers/quaternion
-      { };
-
   tensor = libsForQt5.callPackage ../applications/networking/instant-messengers/tensor { };
 
   libtensorflow = python3.pkgs.tensorflow-build.libtensorflow;
