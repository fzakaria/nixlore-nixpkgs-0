From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipycanvas: replace hatch with hatchling in build-system
Date: Fri, 27 Mar 2026 21:24:10 +0000
Message-ID: <504231.patch.f67447203e3b@nixpkgs.nixlore.dev>
In-Reply-To: <504231@nixpkgs.nixlore.dev>
References: <504231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504231/commits/f67447203e3bbb4204a190be27eb8ed614f37d63
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipycanvas/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipycanvas/default.nix b/pkgs/development/python-modules/ipycanvas/default.nix
index fa05db7ed6ee..ae925f36ac1f 100644
--- a/pkgs/development/python-modules/ipycanvas/default.nix
+++ b/pkgs/development/python-modules/ipycanvas/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  hatch,
+  hatchling,
   hatch-build-scripts,
   hatch-nodejs-version,
   ipywidgets,
@@ -26,11 +26,12 @@ buildPythonPackage rec {
   #
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail '"hatch",' "" \
       --replace-fail '"jupyterlab>=3,<5",' "" \
   '';
 
   build-system = [
-    hatch
+    hatchling
     hatch-build-scripts
     hatch-nodejs-version
   ];
