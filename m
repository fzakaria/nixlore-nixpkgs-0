From: "ismay" <git@ismay.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kara: 0.8.0 -> 1.0.0
Date: Tue, 17 Mar 2026 15:04:22 +0000
Message-ID: <500746.patch.379c9553226f@nixpkgs.nixlore.dev>
In-Reply-To: <500746@nixpkgs.nixlore.dev>
References: <500746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500746/commits/379c9553226f7da2cd10f4c2f044bcd9de26b30a
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kara/package.nix | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
index 6c255ea2e7ca..85198ddd0a12 100644
--- a/pkgs/by-name/ka/kara/package.nix
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -4,27 +4,41 @@
   fetchFromGitHub,
   nix-update-script,
   kdePackages,
+  cmake,
+  qt6,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kara";
-  version = "0.8.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "dhruv8sh";
     repo = "kara";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gdYwgHNnkvayd7GK9H8AZHeKL589hU6MN9DXiUkSU3A=";
+    hash = "sha256-nOMsR9bocDVwH1wB+tGu7y4hnvcAUVTNPXrAzcmws3w=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
 
-    mkdir -p $out/share/plasma/plasmoids/org.dhruv8sh.kara
-    cp metadata.json $out/share/plasma/plasmoids/org.dhruv8sh.kara
-    cp -r contents $out/share/plasma/plasmoids/org.dhruv8sh.kara
+  buildInputs = [
+    kdePackages.libplasma
+    kdePackages.plasma-activities
+    kdePackages.plasma-workspace
+    kdePackages.kwin
+    kdePackages.kcoreaddons
+    kdePackages.kconfig
+    kdePackages.kpackage
+    kdePackages.kdeclarative
+  ];
 
-    runHook postInstall
-  '';
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=$out/share/plasma/plasmoids/org.dhruv8sh.kara"
+    "-DKDE_INSTALL_USE_QT_SYS_PATHS=OFF"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
