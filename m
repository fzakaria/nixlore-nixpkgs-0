From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sabctools: 9.7.0 -> 9.7.2
Date: Sat, 24 Oct 2026 21:36:28 +0000
Message-ID: <578513.patch.40850cf73837@nixpkgs.nixlore.dev>
In-Reply-To: <578513@nixpkgs.nixlore.dev>
References: <578513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578513/commits/40850cf7383710cdbe03cfca6d27ddd84af1f5dc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes the build: since 9.7.0 sabctools builds with scikit-build-core
instead of setuptools. sabnzbd 5.1.3 still pins sabctools 9.6.3, so keep
setuptools as the build system in its override.

Changelog: https://github.com/sabnzbd/sabctools/releases/tag/v9.7.2

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/sa/sabnzbd/package.nix              |  2 ++
 .../python-modules/sabctools/default.nix         | 16 ++++++++++++----
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 698d6b2d4c7a..4f3d55d93fab 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -56,6 +56,8 @@ let
           version = sabctoolsVersion;
           hash = sabctoolsHash;
         };
+        # sabctools switched to scikit-build-core in 9.7.0
+        build-system = [ setuptools ];
       }))
       sabyenc3
       sgmllib3k
diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
index c25d1d055332..067ff98b6e67 100644
--- a/pkgs/development/python-modules/sabctools/default.nix
+++ b/pkgs/development/python-modules/sabctools/default.nix
@@ -2,21 +2,29 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
+  cmake,
+  ninja,
+  scikit-build-core,
   sabnzbd,
 }:
 
 buildPythonPackage rec {
   pname = "sabctools";
-  version = "9.7.0";
+  version = "9.7.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2EuCwjjLp5JPXgmJu8ElgWpq6rGp8cFRBzyAPuVntA0=";
+    hash = "sha256-vAxV9WipR6n8oQp4XPwIZ+2vUlZbGzZTKal3aZYpz0s=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    cmake
+    ninja
+    scikit-build-core
+  ];
+
+  dontUseCmakeConfigure = true;
 
   pythonImportsCheck = [ "sabctools" ];
 
