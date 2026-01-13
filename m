From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.pcov: drop patch
Date: Tue, 13 Jan 2026 12:26:04 +0000
Message-ID: <479661.patch.63ae5f8d4709@nixpkgs.nixlore.dev>
In-Reply-To: <479661@nixpkgs.nixlore.dev>
References: <479661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479661/commits/63ae5f8d47094bef30e82fc8220ee135c64cfcac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4077a1769c2d03beef272a32187a067faa7b2ae)
---
 pkgs/development/php-packages/pcov/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
index 6b162d0c6a81..c925662e6f5b 100644
--- a/pkgs/development/php-packages/pcov/default.nix
+++ b/pkgs/development/php-packages/pcov/default.nix
@@ -17,19 +17,11 @@ buildPecl {
     owner = "krakjoe";
     repo = "pcov";
     tag = "v${version}";
-    hash = "sha256-lyY17Y9chpTO8oeWmDGSh0YSnipYqCuy1qmn9su5Eu8=";
+    hash = "sha256-yz+c1FrjGJAUgnu+azvebqoAN3I/GXLeAlKobNdDiHI=";
   };
 
   buildInputs = [ pcre2 ];
 
-  patches = [
-    # Allow building for PHP 8.4
-    (fetchpatch {
-      url = "https://github.com/krakjoe/pcov/commit/7d764c7c2555e8287351961d72be3ebec4d8743f.patch";
-      hash = "sha256-5wIHrrCwUXQpPdUg+3Kwyop5yvOzQQ3qc4pQXU8q2OM=";
-    })
-  ];
-
   meta = {
     changelog = "https://github.com/krakjoe/pcov/releases/tag/v${version}";
     description = "Self contained php-code-coverage compatible driver for PHP";
