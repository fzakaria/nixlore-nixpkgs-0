From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312.pkgs.pint: use writableTmpDirAsHomeHook
Date: Mon, 10 Nov 2025 09:54:52 +0000
Message-ID: <460297.patch.4a3d3899416d@nixpkgs.nixlore.dev>
In-Reply-To: <460297@nixpkgs.nixlore.dev>
References: <460297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460297/commits/4a3d3899416dc2a8d4232a0278777f4e2e73f634
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pint/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
index 250ef8a8200b..3d12f2f7d398 100644
--- a/pkgs/development/python-modules/pint/default.nix
+++ b/pkgs/development/python-modules/pint/default.nix
@@ -21,6 +21,7 @@
   numpy,
   matplotlib,
   uncertainties,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -60,14 +61,11 @@ buildPythonPackage rec {
     pytest-subtests
     pytest-benchmark
     matplotlib
+    writableTmpDirAsHomeHook
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = {
     changelog = "https://github.com/hgrecco/pint/blob/${version}/CHANGES";
     description = "Physical quantities module";
