From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] veikk-linux-driver-gui: migrate to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:39 +0000
Message-ID: <469165.patch.d1fefd49dabe@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/d1fefd49dabe29ad9bb30221d74150515ab426b1
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ve/veikk-linux-driver-gui/package.nix     | 41 +++++++++++++++++++
 .../misc/veikk-linux-driver-gui/default.nix   | 38 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/ve/veikk-linux-driver-gui/package.nix
 delete mode 100644 pkgs/tools/misc/veikk-linux-driver-gui/default.nix

diff --git a/pkgs/by-name/ve/veikk-linux-driver-gui/package.nix b/pkgs/by-name/ve/veikk-linux-driver-gui/package.nix
new file mode 100644
index 000000000000..8e3673cabf71
--- /dev/null
+++ b/pkgs/by-name/ve/veikk-linux-driver-gui/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "veikk-linux-driver-gui";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "jlam55555";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "02g1q79kwjlzg95w38a1d7nxvcry8xcsvhax2js4c7xqvzhkki5j";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  postBuild = ''
+    make all clean
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp veikk-linux-driver-gui $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Configuration tool for the VEIKK Linux driver";
+    homepage = "https://github.com/jlam55555/veikk-linux-driver-gui/";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nicbk ];
+    mainProgram = "veikk-linux-driver-gui";
+  };
+}
diff --git a/pkgs/tools/misc/veikk-linux-driver-gui/default.nix b/pkgs/tools/misc/veikk-linux-driver-gui/default.nix
deleted file mode 100644
index 8069e7cec5d1..000000000000
--- a/pkgs/tools/misc/veikk-linux-driver-gui/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  qmake,
-}:
-
-mkDerivation rec {
-  pname = "veikk-linux-driver-gui";
-  version = "2.0";
-
-  src = fetchFromGitHub {
-    owner = "jlam55555";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "02g1q79kwjlzg95w38a1d7nxvcry8xcsvhax2js4c7xqvzhkki5j";
-  };
-
-  nativeBuildInputs = [ qmake ];
-
-  postBuild = ''
-    make all clean
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp veikk-linux-driver-gui $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Configuration tool for the VEIKK Linux driver";
-    homepage = "https://github.com/jlam55555/veikk-linux-driver-gui/";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ nicbk ];
-    mainProgram = "veikk-linux-driver-gui";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcab8d81a6db..6f83727d2cb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1097,8 +1097,6 @@ with pkgs;
 
   ufolint = with python3Packages; toPythonApplication ufolint;
 
-  veikk-linux-driver-gui = libsForQt5.callPackage ../tools/misc/veikk-linux-driver-gui { };
-
   ventoy-full = ventoy.override {
     withCryptsetup = true;
     withXfs = true;
