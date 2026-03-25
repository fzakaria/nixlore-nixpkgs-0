From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sat: 1.8.dev30 -> 1.9.dev2
Date: Wed, 25 Mar 2026 18:14:35 +0000
Message-ID: <503454.patch.05dc2f782992@nixpkgs.nixlore.dev>
In-Reply-To: <503454@nixpkgs.nixlore.dev>
References: <503454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503454/commits/05dc2f782992f86c8c3c983270b59e9e50b2223b
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-sat/default.nix       | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index 7f4a8cf420a3..094e040e707b 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -6,10 +6,17 @@
   six,
   pypblib,
   pytestCheckHook,
+  fetchurl,
 }:
+let
+  kissat404src = fetchurl {
+    url = "https://github.com/arminbiere/kissat/archive/refs/tags/rel-4.0.4.tar.gz";
+    hash = "sha256-v+k+qmMjtIAR5LH890s/LiD53lRHZ+coAJ5bIBgpYZM=";
+  };
+in
 buildPythonPackage (finalAttrs: {
   pname = "python-sat";
-  version = "1.8.dev30";
+  version = "1.9.dev2";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -17,9 +24,15 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "python_sat";
-    hash = "sha256-KaR6NPD6wzA0WcYzq/ptRFBeI0Pfumz/S2rVlsDKnU4=";
+    hash = "sha256-JntHdC4xhDVt8uzZzMn7bmIkMFjrwlZWBs8z0E4WeeU=";
   };
 
+  # The kissat source archive is not included in the repo and pysat attempts to
+  # download it at build time. We therefore prefetch and link it.
+  prePatch = ''
+    ln -s ${kissat404src} solvers/kissat404.tar.gz
+  '';
+
   preBuild = ''
     export MAKEFLAGS="-j$NIX_BUILD_CORES"
   '';
