From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adminneo: 5.5.1 -> 5.8.0
Date: Fri, 20 Nov 2026 22:05:34 +0000
Message-ID: <591028.patch.3fc8a19120b8@nixpkgs.nixlore.dev>
In-Reply-To: <591028@nixpkgs.nixlore.dev>
References: <591028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591028/commits/3fc8a19120b8150b8323bc26ec08c50432692828
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile has been removed. We therefore need to call `compile.php`
directly.

(cherry picked from commit c2b614f75a00c4a61097284235078141c919ad82)
---
 pkgs/by-name/ad/adminneo/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
index b7ee74063796..7816502f2cdc 100644
--- a/pkgs/by-name/ad/adminneo/package.nix
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -8,22 +8,26 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adminneo";
-  version = "5.5.1";
+  version = "5.8.0";
 
   src = fetchFromGitHub {
     owner = "adminneo-org";
     repo = "adminneo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hGRuEtOgk2EBCTBv2jMGsV3KjiHRapxDvjnFDTSnPqg=";
+    hash = "sha256-/9U8fhiJ9WykTKVLKIbyG0X5ghDeJG1xOpoIbsxO0/c=";
   };
 
   nativeBuildInputs = [
     php
   ];
 
-  makeFlags = [
-    "PHP=${php}/bin/php"
-  ];
+  buildPhase = ''
+    runHook preBuild
+
+    php bin/compile.php
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
