From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgmpy: reduce openmp threads during tests
Date: Fri, 26 Jun 2026 10:24:16 +0000
Message-ID: <535575.patch.83517f4b0e82@nixpkgs.nixlore.dev>
In-Reply-To: <535575@nixpkgs.nixlore.dev>
References: <535575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535575/commits/83517f4b0e82a2468ea3a91c6637f63966d66948
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These cause haywire on hydra, where the tests just grab all the logical
cores it can get via openmp parallelization.
---
 pkgs/development/python-modules/pgmpy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index cd30e613f033..6c7f3c808f9a 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -94,6 +94,10 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  preCheck = ''
+    export OMP_NUM_THREADS=1
+  '';
+
   pythonImportsCheck = [ "pgmpy" ];
 
   meta = {
