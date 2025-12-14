From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Revert "python3Packages.gguf: exclude optional sentencepiece on Darwin"
Date: Sun, 14 Dec 2025 02:07:13 +0000
Message-ID: <470582.patch.898c5d3d713d@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582/commits/898c5d3d713d0382d34b8ecdd18c6eca4f6dc7a3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9dea22dd33dca2b4b1d645dfae9a0c39fbcdd42d.
---
 pkgs/development/python-modules/gguf/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index 15b619f8374d..4bddf387d180 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -38,12 +37,8 @@ buildPythonPackage rec {
     numpy
     pyside6
     pyyaml
-    tqdm
-  ]
-  # Sentencepiece is optional and its inclusion crashes darwin
-  # See https://github.com/NixOS/nixpkgs/issues/466092
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
     sentencepiece
+    tqdm
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
