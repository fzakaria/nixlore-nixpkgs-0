From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] n3: unstable-2018-08-09 -> 1.12.00-unstable-2023-01-19
Date: Sun, 30 Nov 2025 10:52:12 +0000
Message-ID: <466531.patch.bef541f84f80@nixpkgs.nixlore.dev>
In-Reply-To: <466531@nixpkgs.nixlore.dev>
References: <466531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466531/commits/bef541f84f80fee167db3a5d8f9b36af4900f8c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65222790e0113e7f10a2dbd4921a7c5494ca8e26)
---
 pkgs/by-name/n3/n3/package.nix | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/n3/n3/package.nix b/pkgs/by-name/n3/n3/package.nix
index 4a2618fecfac..2af703321113 100644
--- a/pkgs/by-name/n3/n3/package.nix
+++ b/pkgs/by-name/n3/n3/package.nix
@@ -11,37 +11,34 @@
 
 stdenv.mkDerivation {
   pname = "N3";
-  version = "unstable-2018-08-09";
+  version = "1.12.00-unstable-2023-01-19";
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
     repo = "N3";
-    rev = "010fc2ac58ce1d67b8e6a863fac0809d3203cb9b";
-    sha256 = "06hci7gzhy8p34ggvx7gah2k9yxpwhgmq1cgw8pcd1r82g4rg6kd";
+    rev = "96194790a577293163b6319d00539c8af45c195e";
+    hash = "sha256-iA2dMOc+dlraT44zITrvOLIaJ3iH4a/fU5aS/YzIEGQ=";
   };
 
-  postPatch = ''
-    substituteInPlace src/VolumeHist/DHistogram.cc \
-      --replace "register " ""
-  '';
-
   nativeBuildInputs = [
     cmake
     makeWrapper
   ];
+
   buildInputs = [
     libminc
     ebtks
-  ];
-  propagatedBuildInputs = with perlPackages; [
+  ]
+  ++ (with perlPackages; [
     perl
     MNI-Perllib
     GetoptTabular
-  ];
+  ]);
 
   cmakeFlags = [
     "-DLIBMINC_DIR=${libminc}/lib/cmake"
     "-DEBTKS_DIR=${ebtks}/lib/"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
   postFixup = ''
@@ -50,11 +47,11 @@ stdenv.mkDerivation {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/BIC-MNI/N3";
     description = "MRI non-uniformity correction for MINC files";
-    maintainers = with maintainers; [ bcdarwin ];
-    platforms = platforms.unix;
-    license = licenses.free;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.free;
   };
 }
