From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jkqtplotter: init at 5.0.0-unstable-2025-10-13
Date: Tue, 28 Oct 2025 14:56:31 +0000
Message-ID: <456472.patch.2496dd621bfc@nixpkgs.nixlore.dev>
In-Reply-To: <456472@nixpkgs.nixlore.dev>
References: <456472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456472/commits/2496dd621bfc5306d8e4a42bf4d96662560b01b5
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/jkqtplotter/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/jkqtplotter/default.nix

diff --git a/pkgs/development/libraries/jkqtplotter/default.nix b/pkgs/development/libraries/jkqtplotter/default.nix
new file mode 100644
index 000000000000..8699da76be4b
--- /dev/null
+++ b/pkgs/development/libraries/jkqtplotter/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  qttools,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jkqtplotter";
+  version = "5.0.0-unstable-2025-10-13";
+
+  src = fetchFromGitHub {
+    owner = "jkriege2";
+    repo = "JKQtPlotter";
+    rev = "d243218119b1632987df26baea0d4bc6ccdee533";
+    hash = "sha256-fLkZGl4LYr9zdGjxxhcU6IZkpXV/Sex4TC9DFPyw43M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qttools
+  ];
+
+  meta = {
+    description = "Qt plotting framework";
+    maintainers = [ lib.maintainers.sheepforce ];
+    homepage = "https://github.com/jkriege2/JKQtPlotter";
+    license = lib.licenses.lgpl21Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cf105e26898..d2e9df9395b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3131,6 +3131,8 @@ with pkgs;
 
   jl = haskellPackages.jl;
 
+  jkqtplotter = libsForQt5.callPackage ../development/libraries/jkqtplotter { };
+
   joplin = nodePackages.joplin;
 
   jpylyzer = with python3Packages; toPythonApplication jpylyzer;
