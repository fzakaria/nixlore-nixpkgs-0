From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.shazamio: remove old patch
Date: Wed, 12 Aug 2026 10:06:50 +0000
Message-ID: <551811.patch.faa01da561d9@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811/commits/faa01da561d9fee730dcce940c73a2592df38dbf
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dotX12/ShazamIO/pull/71 was merged. No need for the
patch
---
 pkgs/development/python-modules/shazamio/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/shazamio/default.nix b/pkgs/development/python-modules/shazamio/default.nix
index 2853b3410dc8..c0fd174068f2 100644
--- a/pkgs/development/python-modules/shazamio/default.nix
+++ b/pkgs/development/python-modules/shazamio/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   poetry-core,
   wheel,
   aiofiles,
@@ -28,16 +27,6 @@ buildPythonPackage rec {
     hash = "sha256-beEEr9Y8w0XlC/0+mNL/oWscmnfwt9KChlZ7Ullyk3E=";
   };
 
-  patches = [
-    # remove poetry and virtualenv from build dependencies as they are not used
-    # https://github.com/dotX12/ShazamIO/pull/71
-    (fetchpatch {
-      name = "remove-unused-build-dependencies.patch";
-      url = "https://github.com/dotX12/ShazamIO/commit/5c61e1efe51c2826852da5b6aa6ad8ce3d4012a9.patch";
-      hash = "sha256-KiU5RVBPnSs5qrReFeTe9ePg1fR7y0NchIIHcQwlPaI=";
-    })
-  ];
-
   nativeBuildInputs = [
     poetry-core
     wheel
