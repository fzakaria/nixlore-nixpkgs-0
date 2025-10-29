From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] tpmmanager: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:06 +0000
Message-ID: <456661.patch.af86a3989765@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/af86a398976544fb9a939cdab9bf053cbdf2fd2f
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tpmmanager/default.nix | 60 -------------------
 pkgs/by-name/tp/tpmmanager/package.nix        | 58 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/misc/tpmmanager/default.nix
 create mode 100644 pkgs/by-name/tp/tpmmanager/package.nix

diff --git a/pkgs/applications/misc/tpmmanager/default.nix b/pkgs/applications/misc/tpmmanager/default.nix
deleted file mode 100644
index 2164b56642b8..000000000000
--- a/pkgs/applications/misc/tpmmanager/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtbase,
-  qmake,
-  wrapQtAppsHook,
-  trousers,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tpmmanager";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "Rohde-Schwarz";
-    repo = "TPMManager";
-    tag = "v${version}";
-    hash = "sha256-FhdrUJQq4us6BT8CxgWqWiXnbl900204yjyS3nnQACU=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    trousers
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    install -Dpm755 -D bin/tpmmanager $out/bin/tpmmanager
-
-    mkdir -p $out/share/applications
-    cat > $out/share/applications/tpmmanager.desktop <<EOF
-    [Desktop Entry]
-    Type=Application
-    Version=1.0
-    Name=tpmmanager
-    Comment=TPM manager
-    Exec=$out/bin/tpmmanager
-    Terminal=false
-    EOF
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://projects.sirrix.com/trac/tpmmanager";
-    description = "Tool for managing the TPM";
-    mainProgram = "tpmmanager";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/tp/tpmmanager/package.nix b/pkgs/by-name/tp/tpmmanager/package.nix
new file mode 100644
index 000000000000..b9a6ac8a1f5c
--- /dev/null
+++ b/pkgs/by-name/tp/tpmmanager/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  trousers,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tpmmanager";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "Rohde-Schwarz";
+    repo = "TPMManager";
+    tag = "v${version}";
+    hash = "sha256-FhdrUJQq4us6BT8CxgWqWiXnbl900204yjyS3nnQACU=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    trousers
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dpm755 -D bin/tpmmanager $out/bin/tpmmanager
+
+    mkdir -p $out/share/applications
+    cat > $out/share/applications/tpmmanager.desktop <<EOF
+    [Desktop Entry]
+    Type=Application
+    Version=1.0
+    Name=tpmmanager
+    Comment=TPM manager
+    Exec=$out/bin/tpmmanager
+    Terminal=false
+    EOF
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://projects.sirrix.com/trac/tpmmanager";
+    description = "Tool for managing the TPM";
+    mainProgram = "tpmmanager";
+    license = lib.licenses.gpl2;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d03821feac35..db18aee81b21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4105,8 +4105,6 @@ with pkgs;
 
   trackma-qt = trackma.override { withQT = true; };
 
-  tpmmanager = libsForQt5.callPackage ../applications/misc/tpmmanager { };
-
   trezorctl = with python3Packages; toPythonApplication trezor;
 
   trezor-agent = with python3Packages; toPythonApplication trezor-agent;
