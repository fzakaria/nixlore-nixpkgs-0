From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itk_5_2: fix build with cmake4
Date: Mon, 03 Nov 2025 23:31:45 +0000
Message-ID: <458279.patch.44b2a98a25fc@nixpkgs.nixlore.dev>
In-Reply-To: <458279@nixpkgs.nixlore.dev>
References: <458279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458279/commits/44b2a98a25fce208c208852d8ef36c8dafef2913
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
index ede33338a811..c55c362c6d4f 100644
--- a/pkgs/development/libraries/itk/generic.nix
+++ b/pkgs/development/libraries/itk/generic.nix
@@ -124,7 +124,8 @@ stdenv.mkDerivation {
     "-DITK_USE_SYSTEM_SWIG=ON"
     "-DPY_SITE_PACKAGES_PATH=${placeholder "out"}/${python.sitePackages}"
   ]
-  ++ lib.optionals withVtk [ "-DModule_ITKVtkGlue=ON" ];
+  ++ lib.optionals withVtk [ "-DModule_ITKVtkGlue=ON" ]
+  ++ lib.optionals (lib.versionOlder version "5.4") [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
 
   nativeBuildInputs = [
     cmake
