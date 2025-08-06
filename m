From: "David Mkhitaryan" <dmkhitaryan@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qhotkey: init at 1.5.0-unstable-2025-07-06
Date: Wed, 06 Aug 2025 00:32:34 +0000
Message-ID: <431307.patch.61d57f8bb49d@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307/commits/61d57f8bb49da718061e2bb58ec6d3ae5dd5ceb8
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qhotkey/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  1 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/qhotkey/default.nix

diff --git a/pkgs/development/libraries/qhotkey/default.nix b/pkgs/development/libraries/qhotkey/default.nix
new file mode 100644
index 000000000000..ac140b8125a8
--- /dev/null
+++ b/pkgs/development/libraries/qhotkey/default.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qhotkey";
+  version = "1.5.0-unstable-2025-07-06";
+
+  src = fetchFromGitHub {
+    owner = "Skycoder42";
+    repo = "qhotkey";
+    rev = "6c0e98492c59206139f8490706aadeb8ed033057";
+    hash = "sha256-F+NTVYIB55GlB+p9mgDvJD86n0xOOKMGCRDM8TtnMpo=";
+  };
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    "-DQT_DEFAULT_MAJOR_VERSION=${lib.versions.major qtbase.version}"
+  ];
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    qtbase
+  ];
+
+  meta = {
+    homepage = "https://github.com/Skycoder42/QHotkey";
+    description = "Global shortcut/hotkey for Desktop Qt-Applications";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dmkhitaryan ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 536848b37661..7d6cc2f151dd 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -88,6 +88,7 @@ makeScopeWithSplicing' {
       qcoro = callPackage ../development/libraries/qcoro { };
       qcustomplot = callPackage ../development/libraries/qcustomplot { };
       qgpgme = callPackage ../development/libraries/gpgme { };
+      qhotkey = callPackage ../development/libraries/qhotkey { };
       qmlbox2d = callPackage ../development/libraries/qmlbox2d { };
       packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
 
