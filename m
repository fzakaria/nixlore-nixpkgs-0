From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python312Packages.paddlepaddle: unpin CUDA
Date: Mon, 18 Aug 2025 20:50:27 +0000
Message-ID: <434827.patch.0e0ae0064119@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827/commits/0e0ae0064119d2be25e638372569a21a0433a525
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlepaddle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index ba2235bd86b0..f807bf7aca52 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -10,7 +10,7 @@
   zlib,
   setuptools,
   cudaSupport ? config.cudaSupport or false,
-  cudaPackages_11 ? { },
+  cudaPackages,
   addDriverRunpath,
   # runtime dependencies
   httpx,
@@ -88,7 +88,7 @@ buildPythonPackage {
           (lib.getLib stdenv.cc.cc)
         ]
         ++ lib.optionals cudaSupport (
-          with cudaPackages_11;
+          with cudaPackages;
           [
             cudatoolkit.lib
             cudatoolkit.out
