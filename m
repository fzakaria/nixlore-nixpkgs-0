From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glaze: 8.4.0 -> 9.0.0
Date: Tue, 20 Oct 2026 14:15:46 +0000
Message-ID: <576426.patch.18089db89b90@nixpkgs.nixlore.dev>
In-Reply-To: <576426@nixpkgs.nixlore.dev>
References: <576426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576426/commits/18089db89b90113afb7f6a1a3246a7a0c46fb3d5
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lythe Marvin Lacre <lythe1107@gmail.com>
---
 pkgs/by-name/gl/glaze/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
index 6c6dc1be2c7b..117fd51c1514 100644
--- a/pkgs/by-name/gl/glaze/package.nix
+++ b/pkgs/by-name/gl/glaze/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   openssl,
   enableSIMD ? stdenv.hostPlatform.avx2Support,
@@ -11,14 +12,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glaze";
-  version = "8.4.0";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "stephenberry";
     repo = "glaze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AFq2ctnmFyvkepGSuzYUEqyXhSnykhkkBPao+xVQVL4=";
+    hash = "sha256-dzvKhaSfaDuJ+yHep+OgC6kTRMW59kOtSDw2KD1drVI=";
   };
+  # Rename minify/prettify emit lambda to avoid Qt macro (fixes vicinae until a newer release drops)
+  patches = [
+    (fetchpatch2 {
+      url = "https://patch-diff.githubusercontent.com/raw/stephenberry/glaze/pull/2977.patch";
+      hash = "sha256-xNdjTSsbjyLFoIM/wKvA8janCm8SXX8PpjKYnRoR9fg=";
+    })
+  ];
 
   nativeBuildInputs = [ cmake ];
   propagatedBuildInputs = lib.optionals enableSSL [ openssl ];
