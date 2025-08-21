From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] raspa-data: move to by-name
Date: Thu, 21 Aug 2025 16:51:28 +0000
Message-ID: <435614.patch.36fa7b12c19d@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/36fa7b12c19d087ed03a270103a538ad781ed06c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/molecular-dynamics/raspa/data.nix | 37 -------------------
 pkgs/by-name/ra/raspa-data/package.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/science/molecular-dynamics/raspa/data.nix
 create mode 100644 pkgs/by-name/ra/raspa-data/package.nix

diff --git a/pkgs/applications/science/molecular-dynamics/raspa/data.nix b/pkgs/applications/science/molecular-dynamics/raspa/data.nix
deleted file mode 100644
index 996bc141e706..000000000000
--- a/pkgs/applications/science/molecular-dynamics/raspa/data.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  raspa,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "raspa-data";
-  inherit (raspa) version src;
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/share/raspa"
-    mv examples "$out/share/raspa"
-    mkdir -p "$doc/share/raspa"
-    mv -T "Docs" "$doc/share/raspa/doc"
-    runHook postInstall
-  '';
-
-  # Keep the shebangs of the examples from being patched
-  dontPatchShebangs = true;
-
-  meta = with lib; {
-    inherit (raspa.meta) homepage license maintainers;
-    description = "Example packs and documentation of RASPA";
-    outputsToInstall = [
-      "out"
-      "doc"
-    ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/ra/raspa-data/package.nix b/pkgs/by-name/ra/raspa-data/package.nix
new file mode 100644
index 000000000000..996bc141e706
--- /dev/null
+++ b/pkgs/by-name/ra/raspa-data/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  raspa,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "raspa-data";
+  inherit (raspa) version src;
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/share/raspa"
+    mv examples "$out/share/raspa"
+    mkdir -p "$doc/share/raspa"
+    mv -T "Docs" "$doc/share/raspa/doc"
+    runHook postInstall
+  '';
+
+  # Keep the shebangs of the examples from being patched
+  dontPatchShebangs = true;
+
+  meta = with lib; {
+    inherit (raspa.meta) homepage license maintainers;
+    description = "Example packs and documentation of RASPA";
+    outputsToInstall = [
+      "out"
+      "doc"
+    ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9a825ed9ad1..85be01257a87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15227,8 +15227,6 @@ with pkgs;
 
   raspa = callPackage ../applications/science/molecular-dynamics/raspa { };
 
-  raspa-data = callPackage ../applications/science/molecular-dynamics/raspa/data.nix { };
-
   yacas = libsForQt5.callPackage ../applications/science/math/yacas { };
 
   yacas-gui = yacas.override {
