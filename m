From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] wip
Date: Sun, 28 Sep 2025 16:07:53 +0000
Message-ID: <446934.patch.f185fe354790@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/f185fe354790a824e0962db5f7d17e4a56264325
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dogtail/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 9d5ba439eb90..5f1fc3fbd024 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -14,6 +14,7 @@
   xvfb-run,
   wrapGAppsHook3,
   fetchPypi,
+  gnome-ponytail-daemon,
 }:
 
 buildPythonPackage rec {
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     pygobject3
     pyatspi
     pycairo
+    gnome-ponytail-daemon
   ];
 
   dontWrapGApps = true;
@@ -52,7 +54,13 @@ buildPythonPackage rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  doCheck = false;
+  #doCheck = true;
+
+  #checkPhase = ''
+  #  python -c 'from dogtail.tree import root, Node'
+  #'';
+
+  pythonImportsCheck = [ "dogtail.tree" ];
 
   meta = {
     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
