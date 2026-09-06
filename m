From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.baselines: fix by using setuptools_80 as build-system
Date: Sun, 06 Sep 2026 12:27:52 +0000
Message-ID: <560522.patch.ff81bddb7ad5@nixpkgs.nixlore.dev>
In-Reply-To: <560522@nixpkgs.nixlore.dev>
References: <560522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560522/commits/ff81bddb7ad500d294a5cf9ea5ee6db8e70d13e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baselines/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/baselines/default.nix b/pkgs/development/python-modules/baselines/default.nix
index c339762dc162..067ba844d4f0 100644
--- a/pkgs/development/python-modules/baselines/default.nix
+++ b/pkgs/development/python-modules/baselines/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  setuptools_80,
 
   # dependencies
   click,
@@ -34,7 +34,11 @@ buildPythonPackage {
     hash = "sha256-lK1HRBdKR92E2hHZF5cFZ0P3N1aJ57pw8tazrPOZTEg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    # `pkg_resources` was removed from more recent versions
+    #   ModuleNotFoundError: No module named 'pkg_resources'
+    setuptools_80
+  ];
 
   dependencies = [
     click
