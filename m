From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] kdePackages.kdoctools: add darwin support
Date: Sat, 08 Aug 2026 20:22:24 +0000
Message-ID: <550592.patch.1119fa77ebfc@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/1119fa77ebfc51889354602b08fa1367330ed6fc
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
