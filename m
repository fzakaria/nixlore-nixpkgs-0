From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.nanobind: pypaMetadataOnly
Date: Sun, 10 May 2026 00:22:00 +0000
Message-ID: <518530.patch.9f0265454e00@nixpkgs.nixlore.dev>
In-Reply-To: <518530@nixpkgs.nixlore.dev>
References: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530/commits/9f0265454e0094064be7b5281810bbd9b9e4489e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanobind/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index 1cb6bbfe82de..be34c48c5ab4 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -8,7 +8,6 @@
   cmake,
   ninja,
   pathspec,
-  scikit-build-core,
 
   # dependencies
   eigen,
@@ -41,12 +40,11 @@ buildPythonPackage (finalAttrs: {
     cmake
     ninja
     pathspec
-    scikit-build-core
   ];
 
   dependencies = [ eigen ];
 
-  dontUseCmakeBuildDir = true;
+  pypaMetadataOnly = true;
 
   # nanobind check requires heavy dependencies such as tensorflow
   # which are less than ideal to be imported in children packages that
