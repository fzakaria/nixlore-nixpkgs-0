From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] annoying
Date: Sun, 28 Sep 2025 16:08:01 +0000
Message-ID: <446934.patch.ded1966371ea@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/ded1966371eacb27edbec1defc54a3dd411323f4
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dogtail/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index f3921fb7b62d..b2657e4ab5ee 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -14,12 +14,13 @@
   xvfb-run,
   wrapGAppsHook3,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "dogtail";
   version = "1.0.7";
-  format = "setuptools";
+  pyproject = true;
 
   outputs = [
     "out"
@@ -31,6 +32,14 @@ buildPythonPackage rec {
     sha256 = "sha256-VURwc8li710YRdEZcuIayVeSQEkN6CtON3C5qMOk+zs=";
   };
 
+  patchPhase = ''
+    echo 'dependencies = [
+      "gi",
+      "pygobject3",
+    ]' >> pyproject.toml
+    cat pyproject.toml
+  '';
+
   patches = [ ./nix-support.patch ];
 
   nativeBuildInputs = [
@@ -38,6 +47,7 @@ buildPythonPackage rec {
     dbus
     xvfb-run
     wrapGAppsHook3
+    setuptools
   ]; # for setup hooks
   propagatedBuildInputs = [
     at-spi2-core
