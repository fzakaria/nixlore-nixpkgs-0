From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pydriller: migrate to finalAttrs
Date: Tue, 15 Sep 2026 06:28:24 +0000
Message-ID: <563455.patch.5fc5245e5d9d@nixpkgs.nixlore.dev>
In-Reply-To: <563455@nixpkgs.nixlore.dev>
References: <563455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563455/commits/5fc5245e5d9db6952aa74fe2b0ac35ef0d85b93e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydriller/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydriller/default.nix b/pkgs/development/python-modules/pydriller/default.nix
index 86343a1fca3f..fda7270bbd88 100644
--- a/pkgs/development/python-modules/pydriller/default.nix
+++ b/pkgs/development/python-modules/pydriller/default.nix
@@ -12,7 +12,7 @@
   lizard,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pydriller";
   version = "2.12";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ishepard";
     repo = "pydriller";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-5zBb9z2+Hvkf/XdA9SOMcEQwcSE/r4jg9vW+mpPc5wM=";
   };
 
@@ -45,4 +45,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ felbinger ];
   };
-}
+})
