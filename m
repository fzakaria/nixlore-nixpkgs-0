From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] tipp10: move to by-name
Date: Sat, 31 Jan 2026 21:26:43 +0000
Message-ID: <485734.patch.f072d6644f09@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/f072d6644f090fae781f12397b5d3368964b171a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tipp10/default.nix | 41 -----------------------
 pkgs/by-name/ti/tipp10/package.nix        | 38 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 38 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/tipp10/default.nix
 create mode 100644 pkgs/by-name/ti/tipp10/package.nix

diff --git a/pkgs/applications/misc/tipp10/default.nix b/pkgs/applications/misc/tipp10/default.nix
deleted file mode 100644
index f48ea45a44b5..000000000000
--- a/pkgs/applications/misc/tipp10/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  stdenv,
-  cmake,
-  lib,
-  fetchFromGitLab,
-  qtmultimedia,
-  qttools,
-  qtwayland,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tipp10";
-  version = "3.3.4";
-
-  src = fetchFromGitLab {
-    owner = "tipp10";
-    repo = "tipp10";
-    rev = "v${version}";
-    hash = "sha256-q5D+8Z9dNpCXgRQtVC+0RBHK2szv7M+dwlmW4H7j2qg=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtmultimedia
-    qtwayland
-  ];
-
-  meta = {
-    description = "Learn and train typing with the ten-finger system";
-    mainProgram = "tipp10";
-    homepage = "https://gitlab.com/tipp10/tipp10";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/ti/tipp10/package.nix b/pkgs/by-name/ti/tipp10/package.nix
new file mode 100644
index 000000000000..258fd9aa992f
--- /dev/null
+++ b/pkgs/by-name/ti/tipp10/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  cmake,
+  lib,
+  fetchFromGitLab,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tipp10";
+  version = "3.3.4";
+
+  src = fetchFromGitLab {
+    owner = "tipp10";
+    repo = "tipp10";
+    rev = "v${version}";
+    hash = "sha256-q5D+8Z9dNpCXgRQtVC+0RBHK2szv7M+dwlmW4H7j2qg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt6.qtmultimedia
+    qt6.qtwayland
+  ];
+
+  meta = {
+    description = "Learn and train typing with the ten-finger system";
+    mainProgram = "tipp10";
+    homepage = "https://gitlab.com/tipp10/tipp10";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f11567f30c0a..53ae75068c91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11124,8 +11124,6 @@ with pkgs;
     timeshift-minimal
     ;
 
-  tipp10 = qt6.callPackage ../applications/misc/tipp10 { };
-
   tlp = callPackage ../tools/misc/tlp {
     inherit (linuxPackages) x86_energy_perf_policy;
   };
