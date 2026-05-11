From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/43] droopy: migrate to by-name
Date: Mon, 11 May 2026 22:15:58 +0000
Message-ID: <519173.patch.bd3d3328aa37@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/bd3d3328aa373d21160dfcc78bfcacbf3154a318
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/droopy/default.nix             | 47 -------------------
 pkgs/by-name/dr/droopy/package.nix            | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/networking/droopy/default.nix
 create mode 100644 pkgs/by-name/dr/droopy/package.nix

diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
deleted file mode 100644
index a458b4a81af6..000000000000
--- a/pkgs/applications/networking/droopy/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  wrapPython,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation {
-  pname = "droopy";
-  version = "20160830";
-
-  src = fetchFromGitHub {
-    owner = "stackp";
-    repo = "Droopy";
-    rev = "7a9c7bc46c4ff8b743755be86a9b29bd1a8ba1d9";
-    sha256 = "03i1arwyj9qpfyyvccl21lbpz3rnnp1hsadvc0b23nh1z2ng9sff";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/30.patch";
-      sha256 = "Y6jBraKvVQAiScbvLwezSKeWY3vaAbhaNXEGNaItigQ=";
-    })
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/31.patch";
-      sha256 = "1ig054rxn5r0ph4w4fhmrxlh158c97iqqc7dbnc819adn9nw96l5";
-    })
-  ];
-
-  nativeBuildInputs = [ wrapPython ];
-
-  installPhase = ''
-    install -vD droopy $out/bin/droopy
-    install -vD -m 644 man/droopy.1 $out/share/man/man1/droopy.1
-    wrapPythonPrograms
-  '';
-
-  meta = {
-    description = "Mini Web server that let others upload files to your computer";
-    homepage = "http://stackp.online.fr/droopy";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-    mainProgram = "droopy";
-  };
-
-}
diff --git a/pkgs/by-name/dr/droopy/package.nix b/pkgs/by-name/dr/droopy/package.nix
new file mode 100644
index 000000000000..5f99f688f23d
--- /dev/null
+++ b/pkgs/by-name/dr/droopy/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation {
+  pname = "droopy";
+  version = "20160830";
+
+  src = fetchFromGitHub {
+    owner = "stackp";
+    repo = "Droopy";
+    rev = "7a9c7bc46c4ff8b743755be86a9b29bd1a8ba1d9";
+    sha256 = "03i1arwyj9qpfyyvccl21lbpz3rnnp1hsadvc0b23nh1z2ng9sff";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/30.patch";
+      sha256 = "Y6jBraKvVQAiScbvLwezSKeWY3vaAbhaNXEGNaItigQ=";
+    })
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/31.patch";
+      sha256 = "1ig054rxn5r0ph4w4fhmrxlh158c97iqqc7dbnc819adn9nw96l5";
+    })
+  ];
+
+  nativeBuildInputs = [ python3Packages.wrapPython ];
+
+  installPhase = ''
+    install -vD droopy $out/bin/droopy
+    install -vD -m 644 man/droopy.1 $out/share/man/man1/droopy.1
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    description = "Mini Web server that let others upload files to your computer";
+    homepage = "http://stackp.online.fr/droopy";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+    mainProgram = "droopy";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 204a5f6e6393..4301f72e3ca0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9036,8 +9036,6 @@ with pkgs;
 
   drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { withWayland = true; };
 
-  droopy = python3Packages.callPackage ../applications/networking/droopy { };
-
   evilwm = callPackage ../applications/window-managers/evilwm {
     patches = config.evilwm.patches or [ ];
   };
