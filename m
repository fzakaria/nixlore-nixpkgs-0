From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paperless-ngx: unpin Python
Date: Wed, 29 Jul 2026 09:59:25 +0000
Message-ID: <547039.patch.b702346f7e56@nixpkgs.nixlore.dev>
In-Reply-To: <547039@nixpkgs.nixlore.dev>
References: <547039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547039/commits/b702346f7e5699da9fb808b31e527d1c9bd1f221
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to build fine on 3.14 now.
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 8dcec18e7e32..f3c2b63ed711 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -7,8 +7,7 @@
   callPackage,
   nixosTests,
   gettext,
-  # tests fail and eventually lock up on 3.14
-  python313Packages,
+  python3Packages,
   ghostscript_headless,
   imagemagickBig,
   jbig2enc,
@@ -32,7 +31,7 @@ let
     ocrmypdf = prev.ocrmypdf.override { tesseract = tesseract5; };
   };
 
-  pythonPackages = python313Packages.overrideScope (
+  pythonPackages = python3Packages.overrideScope (
     final: prev:
     lib.composeManyExtensions [ defaultPythonPackageOverrides extraPythonPackageOverrides ] final prev
   );
