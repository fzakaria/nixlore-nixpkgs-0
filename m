From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deep-ep: add missing ninja build-system
Date: Wed, 10 Jun 2026 13:02:39 +0000
Message-ID: <530347.patch.d181cce164cf@nixpkgs.nixlore.dev>
In-Reply-To: <530347@nixpkgs.nixlore.dev>
References: <530347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530347/commits/d181cce164cf53c66b7eaca1086b715fd9ac79c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-ep/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deep-ep/default.nix b/pkgs/development/python-modules/deep-ep/default.nix
index 0ad6abb30b53..e44a19e92407 100644
--- a/pkgs/development/python-modules/deep-ep/default.nix
+++ b/pkgs/development/python-modules/deep-ep/default.nix
@@ -4,8 +4,9 @@
   fetchFromGitHub,
 
   # build-system
-  torch,
+  ninja,
   setuptools,
+  torch,
 
   # env
   cudaPackages,
@@ -50,6 +51,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   };
 
   build-system = [
+    ninja
     setuptools
     torch
   ];
