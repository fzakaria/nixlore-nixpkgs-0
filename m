From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/32] jack-autoconnect: move to by-name/
Date: Tue, 21 Oct 2025 00:10:19 +0000
Message-ID: <454032.patch.60b91288d914@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/60b91288d9145100befa651b2c37dfd6831e92af
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/jack-autoconnect/default.nix        | 45 ------------------
 pkgs/by-name/ja/jack-autoconnect/package.nix  | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 46 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/audio/jack-autoconnect/default.nix
 create mode 100644 pkgs/by-name/ja/jack-autoconnect/package.nix

diff --git a/pkgs/applications/audio/jack-autoconnect/default.nix b/pkgs/applications/audio/jack-autoconnect/default.nix
deleted file mode 100644
index 9d84c9ff669e..000000000000
--- a/pkgs/applications/audio/jack-autoconnect/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  pkg-config,
-  qmake,
-  qtbase,
-  libjack2,
-}:
-mkDerivation {
-  pname = "jack_autoconnect";
-
-  # It does not have any versions (yet?)
-  version = "unstable-2021-02-01";
-
-  src = fetchFromGitHub {
-    owner = "kripton";
-    repo = "jack_autoconnect";
-    rev = "fe0c8f69149e30979e067646f80b9d326341c02b";
-    sha256 = "sha256-imvNc498Q2W9RKmiOoNepSoJzIv2tGvFG6hx+seiifw=";
-  };
-
-  buildInputs = [
-    qtbase
-    libjack2
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-  ];
-
-  installPhase = ''
-    mkdir -p -- "$out/bin"
-    cp -- jack_autoconnect "$out/bin"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/kripton/jack_autoconnect";
-    description = "Tiny application that reacts on port registrations by clients and connects them";
-    mainProgram = "jack_autoconnect";
-    maintainers = with maintainers; [ unclechu ];
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ja/jack-autoconnect/package.nix b/pkgs/by-name/ja/jack-autoconnect/package.nix
new file mode 100644
index 000000000000..f46a4882b66b
--- /dev/null
+++ b/pkgs/by-name/ja/jack-autoconnect/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  libjack2,
+  libsForQt5,
+}:
+stdenv.mkDerivation {
+  pname = "jack_autoconnect";
+
+  # It does not have any versions (yet?)
+  version = "unstable-2021-02-01";
+
+  src = fetchFromGitHub {
+    owner = "kripton";
+    repo = "jack_autoconnect";
+    rev = "fe0c8f69149e30979e067646f80b9d326341c02b";
+    hash = "sha256-imvNc498Q2W9RKmiOoNepSoJzIv2tGvFG6hx+seiifw=";
+  };
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libjack2
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  installPhase = ''
+    mkdir -p -- "$out/bin"
+    cp -- jack_autoconnect "$out/bin"
+  '';
+
+  meta = {
+    homepage = "https://github.com/kripton/jack_autoconnect";
+    description = "Tiny application that reacts on port registrations by clients and connects them";
+    mainProgram = "jack_autoconnect";
+    maintainers = with lib.maintainers; [ unclechu ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08eda57a5239..a5bb892fea6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14254,7 +14254,6 @@ with pkgs;
 
   libjack2 = jack2.override { prefix = "lib"; };
 
-  jack-autoconnect = libsForQt5.callPackage ../applications/audio/jack-autoconnect { };
   jack_autoconnect = jack-autoconnect;
 
   j2cli = with python311Packages; toPythonApplication j2cli;
