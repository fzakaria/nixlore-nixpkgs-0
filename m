From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nengo: 4.0.0 -> 4.1.0, fix build
Date: Sun, 20 Jul 2025 10:11:36 +0000
Message-ID: <426873.patch.88f9bf069f85@nixpkgs.nixlore.dev>
In-Reply-To: <426873@nixpkgs.nixlore.dev>
References: <426873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426873/commits/88f9bf069f8591ae7eaa13524d0916ac65bec99f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nengo/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nengo/default.nix b/pkgs/development/python-modules/nengo/default.nix
index 2b0b65637704..d511a4695b83 100644
--- a/pkgs/development/python-modules/nengo/default.nix
+++ b/pkgs/development/python-modules/nengo/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "nengo";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nengo";
     repo = "nengo";
     tag = "v${version}";
-    sha256 = "sha256-b9mPjKdewIqIeRrddV1/M3bghSyox7Lz6VbfSLCHZjA=";
+    hash = "sha256-yZDnttXU5qMmQwFESkhQb06BXcqPEiPYl54azS5b284=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs =
+  dependencies =
     [
       numpy
     ]
@@ -33,7 +33,6 @@ buildPythonPackage rec {
 
   # checks req missing:
   #   pytest-allclose
-  #   pytest-plt
   #   pytest-rng
   doCheck = false;
 
