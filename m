From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygreat: 2024.0.5 -> 2026.0.0
Date: Mon, 25 May 2026 06:28:04 +0000
Message-ID: <523899.patch.c68342244a0c@nixpkgs.nixlore.dev>
In-Reply-To: <523899@nixpkgs.nixlore.dev>
References: <523899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523899/commits/c68342244a0c0b6df85b334d8e39a21d867ad5bb
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygreat/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pygreat/default.nix b/pkgs/development/python-modules/pygreat/default.nix
index bb3bd2ee8f10..bee64dd72b55 100644
--- a/pkgs/development/python-modules/pygreat/default.nix
+++ b/pkgs/development/python-modules/pygreat/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pygreat";
-  version = "2024.0.5";
+  version = "2026.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
     repo = "libgreat";
     tag = "v${version}";
-    hash = "sha256-2PFeCG7m8qiK3eBX2838P6ZsLoQxcJBG+/TppUMT6dE=";
+    hash = "sha256-m+s2TAJK7UhKWbuSd5ec1O40WeMXxJyTD9yqPOr0LEM=";
   };
 
   sourceRoot = "${src.name}/host";
@@ -26,8 +26,6 @@ buildPythonPackage rec {
       --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
   '';
 
-  pythonRemoveDeps = [ "backports.functools_lru_cache" ];
-
   build-system = [ setuptools ];
 
   dependencies = [ pyusb ];
