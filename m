From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] kdePackages.kdoctools: add darwin support
Date: Sun, 09 Aug 2026 16:05:08 +0000
Message-ID: <550837.patch.9f06ebe9e712@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/9f06ebe9e712b90e1b8562ce829adc1b8ca8f4d6
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kdoctools/datadir-absolute-path.patch | 8 ++++++++
 pkgs/kde/frameworks/kdoctools/default.nix                 | 3 +++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/kde/frameworks/kdoctools/datadir-absolute-path.patch

diff --git a/pkgs/kde/frameworks/kdoctools/datadir-absolute-path.patch b/pkgs/kde/frameworks/kdoctools/datadir-absolute-path.patch
new file mode 100644
index 000000000000..fad46be1828b
--- /dev/null
+++ b/pkgs/kde/frameworks/kdoctools/datadir-absolute-path.patch
@@ -0,0 +1,8 @@
+--- a/config-kdoctools.h.cmake
++++ b/config-kdoctools.h.cmake
+@@ -2,4 +2,4 @@
+ 
+ #define DOCBOOK_XML_CURRDTD "@DocBookXML4_DTD_DIR@"
+ 
+-#define KDOCTOOLS_INSTALL_DATADIR_KF "${CMAKE_INSTALL_PREFIX}/${KDE_INSTALL_DATADIR_KF}"
++#define KDOCTOOLS_INSTALL_DATADIR_KF "${KDE_INSTALL_FULL_DATADIR_KF}"
diff --git a/pkgs/kde/frameworks/kdoctools/default.nix b/pkgs/kde/frameworks/kdoctools/default.nix
index ee5115c9f469..5652014c602e 100644
--- a/pkgs/kde/frameworks/kdoctools/default.nix
+++ b/pkgs/kde/frameworks/kdoctools/default.nix
@@ -9,6 +9,9 @@
 mkKdeDerivation {
   pname = "kdoctools";
 
+  # In nixpkgs KDE_INSTALL_DATADIR_KF is an absolute path, the below logic assumes it's a relative path.
+  patches = [ ./datadir-absolute-path.patch ];
+
   # Perl could be used both at build time and at runtime.
   extraNativeBuildInputs = [
     perl
