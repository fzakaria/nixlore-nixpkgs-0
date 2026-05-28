From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kronometer: migrate to pkgs/by-name
Date: Thu, 28 May 2026 23:37:21 +0000
Message-ID: <525390.patch.efa2e56fdb2d@nixpkgs.nixlore.dev>
In-Reply-To: <525390@nixpkgs.nixlore.dev>
References: <525390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525390/commits/efa2e56fdb2db0386e4e53195bacc969fd1380d1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kronometer/package.nix | 43 +++++++++++++++++++++++
 pkgs/tools/misc/kronometer/default.nix | 48 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 43 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/kr/kronometer/package.nix
 delete mode 100644 pkgs/tools/misc/kronometer/default.nix

diff --git a/pkgs/by-name/kr/kronometer/package.nix b/pkgs/by-name/kr/kronometer/package.nix
new file mode 100644
index 000000000000..c69f64ff6d75
--- /dev/null
+++ b/pkgs/by-name/kr/kronometer/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitLab,
+  stdenv,
+  lib,
+  cmake,
+  kdePackages,
+  qt6,
+}:
+
+stdenv.mkDerivation {
+  pname = "kronometer";
+  version = "2.3.0-unstable-2026-04-06";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "utilities";
+    repo = "kronometer";
+    rev = "ca1e662f4e58540bd072982103204fa1418f5657";
+    hash = "sha256-IhKlFGxUqr7wKcNKnRA6gK9QJeR0QyQaSwYlIsr0wyE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    kdePackages.kdoctools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.kconfig
+    kdePackages.kcrash
+    kdePackages.kwidgetsaddons
+    kdePackages.kxmlgui
+  ];
+
+  meta = {
+    homepage = "https://kde.org/applications/utilities/kronometer/";
+    description = "Stopwatch application";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    mainProgram = "kronometer";
+  };
+}
diff --git a/pkgs/tools/misc/kronometer/default.nix b/pkgs/tools/misc/kronometer/default.nix
deleted file mode 100644
index bc24c8869673..000000000000
--- a/pkgs/tools/misc/kronometer/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  fetchFromGitLab,
-  stdenv,
-  lib,
-  cmake,
-  extra-cmake-modules,
-  kdoctools,
-  wrapQtAppsHook,
-  kconfig,
-  kcrash,
-  kwidgetsaddons,
-  kxmlgui,
-}:
-
-stdenv.mkDerivation {
-  pname = "kronometer";
-  version = "2.3.0-unstable-2026-04-06";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "utilities";
-    repo = "kronometer";
-    rev = "ca1e662f4e58540bd072982103204fa1418f5657";
-    hash = "sha256-IhKlFGxUqr7wKcNKnRA6gK9QJeR0QyQaSwYlIsr0wyE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    kdoctools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kconfig
-    kcrash
-    kwidgetsaddons
-    kxmlgui
-  ];
-
-  meta = {
-    homepage = "https://kde.org/applications/utilities/kronometer/";
-    description = "Stopwatch application";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    mainProgram = "kronometer";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d0e11e21108..78131ec10b8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2580,8 +2580,6 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
-  kronometer = kdePackages.callPackage ../tools/misc/kronometer { };
-
   limine-full = limine.override { enableAll = true; };
 
   logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
