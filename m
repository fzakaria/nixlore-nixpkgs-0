From: "Michael Mussato" <michimussato@etik.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyhon3Packages.clip: fix build
Date: Sat, 14 Nov 2026 12:48:09 +0000
Message-ID: <588152.patch.1c7937c08b0a@nixpkgs.nixlore.dev>
In-Reply-To: <588152@nixpkgs.nixlore.dev>
References: <588152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588152/commits/1c7937c08b0af8d5ccc8474d2e38d9d9db274373
X-GitHub-Login: michimussato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build by adding standard-pkg-resources as dependency, also fix the
version string.
---
 pkgs/development/python-modules/clip/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix
index 5adc72d025a1..91c86ab3d306 100644
--- a/pkgs/development/python-modules/clip/default.nix
+++ b/pkgs/development/python-modules/clip/default.nix
@@ -8,11 +8,12 @@
   torch,
   torchvision,
   tqdm,
+  standard-pkg-resources,
 }:
 
 buildPythonPackage {
   pname = "clip";
-  version = "1.0-unstable-2022-07-27";
+  version = "1.0-unstable-2026-03-25";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -30,6 +31,7 @@ buildPythonPackage {
     torch
     torchvision
     tqdm
+    standard-pkg-resources
   ];
 
   pythonImportsCheck = [ "clip" ];
