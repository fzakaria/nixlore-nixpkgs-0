From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jalali-core: migrate to finalAttrs
Date: Thu, 03 Dec 2026 10:43:27 +0000
Message-ID: <597021.patch.539d9db2f1a7@nixpkgs.nixlore.dev>
In-Reply-To: <597021@nixpkgs.nixlore.dev>
References: <597021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597021/commits/539d9db2f1a7860247ff449751011be32d1c6f26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jalali-core/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jalali-core/default.nix b/pkgs/development/python-modules/jalali-core/default.nix
index 5c2afe781839..fdd9d00dfcb6 100644
--- a/pkgs/development/python-modules/jalali-core/default.nix
+++ b/pkgs/development/python-modules/jalali-core/default.nix
@@ -5,14 +5,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jalali-core";
   version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "jalali_core";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-mA6NlIXhiPXUOWxYbotvgekmr2/u8jJa9C8+BynEa+M=";
   };
 
@@ -29,4 +29,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl2Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
