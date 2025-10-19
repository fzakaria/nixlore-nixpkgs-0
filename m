From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kronometer: 2.3.0 -> 2.3.0-unstable-2025-10-18; modernise
Date: Sun, 19 Oct 2025 00:44:33 +0000
Message-ID: <453381.patch.b30ffea3ad9b@nixpkgs.nixlore.dev>
In-Reply-To: <453381@nixpkgs.nixlore.dev>
References: <453381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453381/commits/b30ffea3ad9ba71e8507a87053fd5811b4f598ee
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kronometer/package.nix | 53 ++++++++++++++++++++++++++
 pkgs/tools/misc/kronometer/default.nix | 37 ------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 53 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/kr/kronometer/package.nix
 delete mode 100644 pkgs/tools/misc/kronometer/default.nix

diff --git a/pkgs/by-name/kr/kronometer/package.nix b/pkgs/by-name/kr/kronometer/package.nix
new file mode 100644
index 000000000000..79c15a05d5f4
--- /dev/null
+++ b/pkgs/by-name/kr/kronometer/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  fetchFromGitLab,
+  lib,
+  nix-update-script,
+  kdePackages,
+  cmake,
+  gettext,
+}:
+
+stdenv.mkDerivation {
+  pname = "kronometer";
+  version = "2.3.0-unstable-2025-10-18";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    repo = "kronometer";
+    owner = "utilities";
+    rev = "6b83344d65f4e039b947d15261c11ae80ed3900d";
+    hash = "sha256-0DDPjL4VDsz8h9c1WfGEoE/ISTGIPUQpjwvP+1Q6Tqk=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    cmake
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    kdePackages.extra-cmake-modules
+    kdePackages.kdoctools
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.kconfig
+    kdePackages.kcrash
+    kdePackages.kxmlgui
+    kdePackages.qtbase
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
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
index f8442ecd6c46..000000000000
--- a/pkgs/tools/misc/kronometer/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  mkDerivation,
-  fetchurl,
-  lib,
-  extra-cmake-modules,
-  kdoctools,
-  kconfig,
-  kcrash,
-  kinit,
-}:
-
-mkDerivation rec {
-  pname = "kronometer";
-  version = "2.3.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kronometer/${version}/src/kronometer-${version}.tar.xz";
-    sha256 = "sha256-dbnhom8PRo0Bay3DzS2P0xQSrJaMXD51UadQL3z6xHY=";
-  };
-
-  meta = with lib; {
-    homepage = "https://kde.org/applications/utilities/kronometer/";
-    description = "Stopwatch application";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ peterhoeg ];
-    mainProgram = "kronometer";
-  };
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-  ];
-  propagatedBuildInputs = [
-    kconfig
-    kcrash
-    kinit
-  ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 486b519307ce..041313f9e58c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3211,8 +3211,6 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
-  kronometer = libsForQt5.callPackage ../tools/misc/kronometer { };
-
   kwalletcli = libsForQt5.callPackage ../tools/security/kwalletcli { };
 
   ksmoothdock = libsForQt5.callPackage ../applications/misc/ksmoothdock { };
