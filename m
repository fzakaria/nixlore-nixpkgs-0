From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simdutf: 8.2.0 -> 9.0.0
Date: Wed, 22 Apr 2026 15:11:48 +0000
Message-ID: <512430.patch.5e26f5d37c1e@nixpkgs.nixlore.dev>
In-Reply-To: <512430@nixpkgs.nixlore.dev>
References: <512430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512430/commits/5e26f5d37c1e8e9894d514a8d8779a4025e207b4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/simdutf/simdutf/releases/tag/v9.0.0

diff: https://github.com/simdutf/simdutf/compare/v8.2.0...v9.0.0
---
 pkgs/by-name/si/simdutf/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
index f7bc7022f1d7..3d3cf9db041e 100644
--- a/pkgs/by-name/si/simdutf/package.nix
+++ b/pkgs/by-name/si/simdutf/package.nix
@@ -11,20 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simdutf";
-  version = "8.2.0";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "simdutf";
     repo = "simdutf";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0eERD9/ZgaEStbeCiM3gi6IDPRU7ZwrSnGl+SL0Zcfc=";
+    hash = "sha256-psMMF26+nTwdbtPfFFE3fXkatrh9Bp9qMsrdI/FmrDg=";
   };
 
-  # Fix build on darwin
-  postPatch = ''
-    substituteInPlace tools/CMakeLists.txt --replace "-Wl,--gc-sections" ""
-  '';
-
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
