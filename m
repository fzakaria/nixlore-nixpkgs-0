From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] calcmysky: move to by-name
Date: Sat, 03 Jan 2026 01:42:00 +0000
Message-ID: <476463.patch.1778c8ed15d1@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/1778c8ed15d1cf21df8dbfd76a1816b1d68e4da1
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/calcmysky/default.nix   | 48 -------------------
 pkgs/by-name/ca/calcmysky/package.nix         | 47 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/science/astronomy/calcmysky/default.nix
 create mode 100644 pkgs/by-name/ca/calcmysky/package.nix

diff --git a/pkgs/applications/science/astronomy/calcmysky/default.nix b/pkgs/applications/science/astronomy/calcmysky/default.nix
deleted file mode 100644
index 5c961c99a85c..000000000000
--- a/pkgs/applications/science/astronomy/calcmysky/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  glm,
-  eigen,
-  qtbase,
-  stellarium,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "calcmysky";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "10110111";
-    repo = "CalcMySky";
-    tag = "v${version}";
-    hash = "sha256-AuDHLgOS+Cu2xSJQVi8XfrINoh18STP1ox7JElafW3k=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    glm
-    eigen
-    qtbase
-  ];
-
-  cmakeFlags = [ "-DQT_VERSION=6" ];
-
-  doCheck = true;
-
-  passthru.tests = {
-    inherit stellarium;
-  };
-
-  meta = {
-    description = "Simulator of light scattering by planetary atmospheres";
-    homepage = "https://github.com/10110111/CalcMySky";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/by-name/ca/calcmysky/package.nix b/pkgs/by-name/ca/calcmysky/package.nix
new file mode 100644
index 000000000000..aa0f2562fcf8
--- /dev/null
+++ b/pkgs/by-name/ca/calcmysky/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  glm,
+  eigen,
+  stellarium,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "calcmysky";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "10110111";
+    repo = "CalcMySky";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AuDHLgOS+Cu2xSJQVi8XfrINoh18STP1ox7JElafW3k=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    glm
+    eigen
+    qt6.qtbase
+  ];
+
+  cmakeFlags = [ "-DQT_VERSION=6" ];
+
+  doCheck = true;
+
+  passthru.tests = {
+    inherit stellarium;
+  };
+
+  meta = {
+    description = "Simulator of light scattering by planetary atmospheres";
+    homepage = "https://github.com/10110111/CalcMySky";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ nickcao ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd3a52b07801..2b39b1e084db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9915,8 +9915,6 @@ with pkgs;
 
   breezy = with python3Packages; toPythonApplication breezy;
 
-  calcmysky = qt6Packages.callPackage ../applications/science/astronomy/calcmysky { };
-
   # calico-felix and calico-node have not been packaged due to libbpf, linking issues
   inherit (callPackage ../applications/networking/cluster/calico { })
     calico-apiserver
