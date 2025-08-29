From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vdirsyncer: 0.19.3 -> 0.20.0
Date: Fri, 29 Aug 2025 12:26:44 +0000
Message-ID: <438244.patch.22255dd9d8c9@nixpkgs.nixlore.dev>
In-Reply-To: <438244@nixpkgs.nixlore.dev>
References: <438244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438244/commits/22255dd9d8c94e97e208bc0c57139cd2e8c856cf
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vdirsyncer/default.nix     | 20 +++----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index fa3e4b67be06..8687f00e1434 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -29,36 +29,21 @@
 
 buildPythonPackage rec {
   pname = "vdirsyncer";
-  version = "0.19.3";
+  version = "0.20.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5DeFH+uYXew1RGVPj5z23RCbCwP34ZlWCGYDCS/+so8=";
+    hash = "sha256-/rGlM1AKlcFP0VVzOhBW/jWRklU9gsB8a6BPy/xAsS0=";
   };
 
-  patches = [
-    (
-      # Fix event_loop missing
-      # TODO: remove it after vdirsyncer release 0.19.4
-      fetchpatch {
-        # https://github.com/pimutils/vdirsyncer/pull/1185
-        url = "https://github.com/pimutils/vdirsyncer/commit/164559ad7a95ed795ce4ae8d9b287bd27704742d.patch";
-        hash = "sha256-nUGvkBnHr8nVPpBuhQ5GjaRs3QSxokdZUEIsOrQ+lpo=";
-      }
-    )
-  ];
-
   nativeBuildInputs = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
-  pythonRelaxDeps = [ "aiostream" ];
-
   propagatedBuildInputs = [
     atomicwrites
     click
@@ -79,6 +64,7 @@ buildPythonPackage rec {
     pytest-asyncio
     trustme
     aioresponses
+    wheel
   ];
 
   preCheck = ''
