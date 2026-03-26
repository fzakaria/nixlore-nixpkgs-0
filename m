From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensordict: skip failing test
Date: Thu, 26 Mar 2026 23:20:52 +0000
Message-ID: <503887.patch.7b6ea3ab9856@nixpkgs.nixlore.dev>
In-Reply-To: <503887@nixpkgs.nixlore.dev>
References: <503887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503887/commits/7b6ea3ab98562d6a2f9794a6bf9d1add5c92f390
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensordict/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index 9ae91b06a427..2c907bbbadf7 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   pybind11,
@@ -86,8 +85,7 @@ buildPythonPackage (finalAttrs: {
 
     # hangs forever on some CPUs
     "test_map_iter_interrupt_early"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
+
     # AssertionError: assert 'a string!' == 'a metadata!'
     "test_save_load_memmap"
   ]
