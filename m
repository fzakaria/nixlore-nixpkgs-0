From: "ismay" <263015513+ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 15:23:11 +0000
Message-ID: <492805.patch.32656a8d4e83@nixpkgs.nixlore.dev>
In-Reply-To: <492805@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805/commits/32656a8d4e835555c2fa1f578cc25bab48ce4376
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kara/package.nix | 35 ++++++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
index 6c255ea2e7ca..cf1b1561c290 100644
--- a/pkgs/by-name/ka/kara/package.nix
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -7,22 +7,41 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kara";
-  version = "0.8.0";
+  version = "0.8.0-unstable-2026-02-20";
 
   src = fetchFromGitHub {
     owner = "dhruv8sh";
     repo = "kara";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-gdYwgHNnkvayd7GK9H8AZHeKL589hU6MN9DXiUkSU3A=";
+    rev = "2c9f7926d2da41324e9f56355be314a5c76fe022";
+    hash = "sha256-SqFEtz4X9ZbzA4hEgHLDIqhQE0kuB6ht5i1gyFeEHyM=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = with pkgs; [
+    cmake
+    extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = with pkgs.kdePackages; [
+    libplasma
+    plasma-activities
+    plasma-workspace
+    kwin
+    kcoreaddons
+    kconfig
+    kpackage
+    kdeclarative
+  ];
 
-    mkdir -p $out/share/plasma/plasmoids/org.dhruv8sh.kara
-    cp metadata.json $out/share/plasma/plasmoids/org.dhruv8sh.kara
-    cp -r contents $out/share/plasma/plasmoids/org.dhruv8sh.kara
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=$out/share/plasma/plasmoids/org.dhruv8sh.kara"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DKDE_INSTALL_USE_QT_SYS_PATHS=OFF"
+  ];
 
+  installPhase = ''
+    runHook preInstall
+    cmake --install .
     runHook postInstall
   '';
 
