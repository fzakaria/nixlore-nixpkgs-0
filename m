From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvfancontrol: migrate to by-name
Date: Thu, 05 Mar 2026 21:14:48 +0000
Message-ID: <496990.patch.f73ca04ed4e4@nixpkgs.nixlore.dev>
In-Reply-To: <496990@nixpkgs.nixlore.dev>
References: <496990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496990/commits/f73ca04ed4e4ec846fee1bcb85b33fd77be86b30
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvfancontrol/package.nix | 45 ++++++++++++++++++++++++
 pkgs/tools/misc/nvfancontrol/default.nix | 43 ----------------------
 pkgs/top-level/all-packages.nix          |  4 ---
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/nv/nvfancontrol/package.nix
 delete mode 100644 pkgs/tools/misc/nvfancontrol/default.nix

diff --git a/pkgs/by-name/nv/nvfancontrol/package.nix b/pkgs/by-name/nv/nvfancontrol/package.nix
new file mode 100644
index 000000000000..7fa9d965320d
--- /dev/null
+++ b/pkgs/by-name/nv/nvfancontrol/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  linuxPackages,
+  libx11,
+  libxext,
+}:
+let
+  libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+in
+rustPlatform.buildRustPackage rec {
+  pname = "nvfancontrol";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "foucault";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-0WBQSnTYVc3sNmZf/KFzznMg9AVsyaBgdx/IvG1dZAw=";
+  };
+
+  cargoHash = "sha256-nJc1G9R0+o22H1KiBtzfdcIIfKrD+Dksl7HsZ2ICD7U=";
+
+  nativeBuildInputs = [
+    libXNVCtrl
+    libx11
+    libxext
+  ];
+
+  # Needed for static linking
+  preConfigure = ''
+    export LIBRARY_PATH=${libXNVCtrl}/lib:${libx11}/lib:${libxext}/lib
+  '';
+
+  meta = {
+    description = "Nvidia dynamic fan control for Linux";
+    homepage = "https://github.com/foucault/nvfancontrol";
+    changelog = "https://github.com/foucault/nvfancontrol/releases/tag/${version}";
+    license = with lib.licenses; [ gpl3Only ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ devins2518 ];
+    mainProgram = "nvfancontrol";
+  };
+}
diff --git a/pkgs/tools/misc/nvfancontrol/default.nix b/pkgs/tools/misc/nvfancontrol/default.nix
deleted file mode 100644
index 48b7872c9c84..000000000000
--- a/pkgs/tools/misc/nvfancontrol/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  libXNVCtrl,
-  libx11,
-  libxext,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "nvfancontrol";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "foucault";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-0WBQSnTYVc3sNmZf/KFzznMg9AVsyaBgdx/IvG1dZAw=";
-  };
-
-  cargoHash = "sha256-nJc1G9R0+o22H1KiBtzfdcIIfKrD+Dksl7HsZ2ICD7U=";
-
-  nativeBuildInputs = [
-    libXNVCtrl
-    libx11
-    libxext
-  ];
-
-  # Needed for static linking
-  preConfigure = ''
-    export LIBRARY_PATH=${libXNVCtrl}/lib:${libx11}/lib:${libxext}/lib
-  '';
-
-  meta = {
-    description = "Nvidia dynamic fan control for Linux";
-    homepage = "https://github.com/foucault/nvfancontrol";
-    changelog = "https://github.com/foucault/nvfancontrol/releases/tag/${version}";
-    license = with lib.licenses; [ gpl3Only ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ devins2518 ];
-    mainProgram = "nvfancontrol";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a74ca9d7fd5c..116195a47354 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3082,10 +3082,6 @@ with pkgs;
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
 
-  nvfancontrol = callPackage ../tools/misc/nvfancontrol {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
-  };
-
   nwdiag = with python3Packages; toPythonApplication nwdiag;
 
   ofono-phonesim = libsForQt5.callPackage ../development/tools/ofono-phonesim { };
