From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] dropbox: move to by-name
Date: Mon, 29 Sep 2025 16:56:19 +0000
Message-ID: <447235.patch.8f89e01540c0@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/8f89e01540c06ba64a5ff40d6772c4fadfe945e5
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dropbox/package.nix           | 45 +++++++++++++++++++
 .../xfce/thunar-plugins/dropbox/default.nix   | 45 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 45 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/dr/dropbox/package.nix
 delete mode 100644 pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix

diff --git a/pkgs/by-name/dr/dropbox/package.nix b/pkgs/by-name/dr/dropbox/package.nix
new file mode 100644
index 000000000000..822c9d837fd8
--- /dev/null
+++ b/pkgs/by-name/dr/dropbox/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+  thunar,
+  cmake,
+  ninja,
+  xfce,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "thunar-dropbox";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "Jeinzi";
+    repo = "thunar-dropbox";
+    rev = version;
+    sha256 = "sha256-uYqO87ftEtnSRn/yMSF1jVGleYXR3hVj2Jb1/kAd64Y=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    thunar
+    gtk3
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    homepage = "https://github.com/Jeinzi/thunar-dropbox";
+    description = "Plugin that adds context-menu items for Dropbox to Thunar";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    teams = [ teams.xfce ];
+  };
+}
diff --git a/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix b/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
deleted file mode 100644
index 822c9d837fd8..000000000000
--- a/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  gtk3,
-  thunar,
-  cmake,
-  ninja,
-  xfce,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "thunar-dropbox";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "Jeinzi";
-    repo = "thunar-dropbox";
-    rev = version;
-    sha256 = "sha256-uYqO87ftEtnSRn/yMSF1jVGleYXR3hVj2Jb1/kAd64Y=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    thunar
-    gtk3
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    homepage = "https://github.com/Jeinzi/thunar-dropbox";
-    description = "Plugin that adds context-menu items for Dropbox to Thunar";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    teams = [ teams.xfce ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b158434a9d84..2f66e8403f2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12814,7 +12814,6 @@ with pkgs;
     imlib2 = imlib2Full;
   };
 
-  dropbox = callPackage ../applications/networking/dropbox { };
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
 
