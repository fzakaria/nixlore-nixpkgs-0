From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3Packages.scikit-hep-testdata: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 06:52:53 +0000
Message-ID: <481858.patch.776f2d99e6a3@nixpkgs.nixlore.dev>
In-Reply-To: <481858@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858/commits/776f2d99e6a39564877d90ce408d90200a245b46
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-hep-testdata/default.nix           | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-hep-testdata/default.nix b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
index f3ec89b963ca..af270a36233d 100644
--- a/pkgs/development/python-modules/scikit-hep-testdata/default.nix
+++ b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
@@ -9,8 +9,6 @@
   # dependencies
   pyyaml,
   requests,
-  pythonAtLeast,
-  importlib-resources,
 }:
 
 buildPythonPackage rec {
@@ -30,8 +28,7 @@ buildPythonPackage rec {
   dependencies = [
     pyyaml
     requests
-  ]
-  ++ lib.optionals (!pythonAtLeast "3.9") [ importlib-resources ];
+  ];
 
   SKHEP_DATA = 1; # install the actual root files
 
