From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.nrgkick-api: migrate to finalAttrs
Date: Thu, 29 Jan 2026 02:53:20 +0000
Message-ID: <484946.patch.6020924d7160@nixpkgs.nixlore.dev>
In-Reply-To: <484946@nixpkgs.nixlore.dev>
References: <484946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484946/commits/6020924d7160a4c44044b87ce62f5383661c91fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nrgkick-api/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nrgkick-api/default.nix b/pkgs/development/python-modules/nrgkick-api/default.nix
index 1a03dd09a5ee..c02cbedc3eee 100644
--- a/pkgs/development/python-modules/nrgkick-api/default.nix
+++ b/pkgs/development/python-modules/nrgkick-api/default.nix
@@ -10,7 +10,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nrgkick-api";
   version = "1.7.0";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "andijakl";
     repo = "nrgkick-api";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-q9mLX+DjNSyvjJ6hNPZckaHTNNelOsOlOe9XeVqutaU=";
   };
 
@@ -38,8 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for NRGkick Gen2 EV charger local REST API";
     homepage = "https://github.com/andijakl/nrgkick-api";
-    changelog = "https://github.com/andijakl/nrgkick-api/releases/tag/${src.tag}";
+    changelog = "https://github.com/andijakl/nrgkick-api/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
