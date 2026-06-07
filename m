From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.cheetah3: migrate to pyproject
Date: Sun, 07 Jun 2026 07:45:25 +0000
Message-ID: <529047.patch.e3e9e48993d6@nixpkgs.nixlore.dev>
In-Reply-To: <529047@nixpkgs.nixlore.dev>
References: <529047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529047/commits/e3e9e48993d6dce6040ee85c326617a99779dac3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cheetah3/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
index 8006522a60c1..b437fc55877a 100644
--- a/pkgs/development/python-modules/cheetah3/default.nix
+++ b/pkgs/development/python-modules/cheetah3/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cheetah3";
   version = "3.4.0.post5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CheetahTemplate3";
@@ -16,6 +17,8 @@ buildPythonPackage rec {
     hash = "sha256-qWV6ncSe4JbGZD7sLc/kEXY1pUM1II24UgsS/zX872Y=";
   };
 
+  build-system = [ setuptools ];
+
   doCheck = false; # Circular dependency
 
   pythonImportsCheck = [ "Cheetah" ];
