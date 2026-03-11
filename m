From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ipycanvas: unbreak
Date: Wed, 11 Mar 2026 17:55:00 +0000
Message-ID: <498974.patch.141ecf46c165@nixpkgs.nixlore.dev>
In-Reply-To: <498974@nixpkgs.nixlore.dev>
References: <498974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498974/commits/141ecf46c165c969a3d4639f37eab9df27bc9116
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipycanvas/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipycanvas/default.nix b/pkgs/development/python-modules/ipycanvas/default.nix
index 55eb9f22fabe..fa05db7ed6ee 100644
--- a/pkgs/development/python-modules/ipycanvas/default.nix
+++ b/pkgs/development/python-modules/ipycanvas/default.nix
@@ -2,7 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  hatchling,
+  hatch,
+  hatch-build-scripts,
+  hatch-nodejs-version,
   ipywidgets,
   numpy,
   pillow,
@@ -27,7 +29,11 @@ buildPythonPackage rec {
       --replace-fail '"jupyterlab>=3,<5",' "" \
   '';
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatch
+    hatch-build-scripts
+    hatch-nodejs-version
+  ];
 
   env.HATCH_BUILD_NO_HOOKS = true;
 
