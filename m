From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] looks goodish
Date: Sun, 28 Sep 2025 16:08:10 +0000
Message-ID: <446934.patch.08224f36d3a5@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/08224f36d3a5370176c0f628440725bbe717b2e6
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogtail/default.nix            | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 6e8ebaddc3ed..3443e5402740 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -15,7 +15,7 @@
   wrapGAppsHook3,
   fetchPypi,
   setuptools,
-  gnome-ponytail-daemon,
+  ponytail,
 }:
 
 buildPythonPackage rec {
@@ -33,14 +33,6 @@ buildPythonPackage rec {
     sha256 = "sha256-VURwc8li710YRdEZcuIayVeSQEkN6CtON3C5qMOk+zs=";
   };
 
-  patchPhase = ''
-    echo 'dependencies = [
-      "gi",
-      "pygobject3",
-    ]' >> pyproject.toml
-    cat pyproject.toml
-  '';
-
   patches = [ ./nix-support.patch ];
 
   nativeBuildInputs = [
@@ -49,14 +41,15 @@ buildPythonPackage rec {
     xvfb-run
     wrapGAppsHook3
     setuptools
-  ]; # for setup hooks
+  ];
+
   propagatedBuildInputs = [
-    gnome-ponytail-daemon
     at-spi2-core
     gtk3
     pygobject3
     pyatspi
     pycairo
+    ponytail
   ];
 
   checkPhase = ''
