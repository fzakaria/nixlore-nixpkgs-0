From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages: fix makeWrapperArgs
Date: Sun, 23 Aug 2026 19:23:44 +0000
Message-ID: <555828.patch.ac28b05cae99@nixpkgs.nixlore.dev>
In-Reply-To: <555828@nixpkgs.nixlore.dev>
References: <555828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555828/commits/ac28b05cae9991db89bc8daca8136eb09d025da1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dnf-plugins-core/default.nix            | 5 ++++-
 pkgs/development/python-modules/gprof2dot/default.nix      | 7 ++++++-
 pkgs/development/python-modules/luigi/default.nix          | 2 +-
 pkgs/development/python-modules/pynitrokey/default.nix     | 3 ++-
 pkgs/development/python-modules/weasyprint/default.nix     | 6 +++++-
 5 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
index cf9ace0fdf8f..498d78c163c7 100644
--- a/pkgs/development/python-modules/dnf-plugins-core/default.nix
+++ b/pkgs/development/python-modules/dnf-plugins-core/default.nix
@@ -117,7 +117,10 @@ buildPythonPackage rec {
     done
   '';
 
-  makeWrapperArgs = [ ''--add-flags "--setopt=pluginpath=$out/${python.sitePackages}/dnf-plugins"'' ];
+  makeWrapperArgs = [
+    "--add-flags"
+    "--setopt=pluginpath=$out/${python.sitePackages}/dnf-plugins"
+  ];
 
   meta = {
     description = "Core plugins to use with DNF package manager";
diff --git a/pkgs/development/python-modules/gprof2dot/default.nix b/pkgs/development/python-modules/gprof2dot/default.nix
index 6ded58a21324..d5341742ad50 100644
--- a/pkgs/development/python-modules/gprof2dot/default.nix
+++ b/pkgs/development/python-modules/gprof2dot/default.nix
@@ -18,7 +18,12 @@ buildPythonPackage rec {
     hash = "sha256-kX/DCXO/qwm1iF44gG7aBSUpG4Vf2Aer0zwrtq4YNHo=";
   };
 
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ graphviz ]}" ];
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ graphviz ])
+  ];
 
   # Needed so dot is on path of the test script
   nativeCheckInputs = [ graphviz ];
diff --git a/pkgs/development/python-modules/luigi/default.nix b/pkgs/development/python-modules/luigi/default.nix
index 538da4348504..9dbb19fe1ab9 100644
--- a/pkgs/development/python-modules/luigi/default.nix
+++ b/pkgs/development/python-modules/luigi/default.nix
@@ -46,8 +46,8 @@ buildPythonPackage (finalAttrs: {
   makeWrapperArgs = [
     "--prefix"
     "PYTHONPATH"
-    "."
     ":"
+    "."
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index 44390d0cebdb..30112d54c366 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -71,7 +71,8 @@ buildPythonPackage {
   # It is only usable from the wrapped bin/nitropy
   makeWrapperArgs = [
     "--set"
-    "LIBNK_PATH ${lib.makeLibraryPath [ libnitrokey ]}"
+    "LIBNK_PATH"
+    (lib.makeLibraryPath [ libnitrokey ])
   ];
 
   pythonImportsCheck = [ "pynitrokey" ];
diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 4e141f68ed36..9aef97c0d127 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -125,7 +125,11 @@ buildPythonPackage (finalAttrs: {
   '';
 
   # Set env variable explicitly for Darwin, but allow overriding when invoking directly
-  makeWrapperArgs = [ "--set-default FONTCONFIG_FILE ${finalAttrs.env.FONTCONFIG_FILE}" ];
+  makeWrapperArgs = [
+    "--set-default"
+    "FONTCONFIG_FILE"
+    finalAttrs.env.FONTCONFIG_FILE
+  ];
 
   pythonImportsCheck = [ "weasyprint" ];
 
