From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywayland: 0.4.18 -> 0.4.19
Date: Thu, 24 Sep 2026 10:13:06 +0000
Message-ID: <566468.patch.0b90a3caf50f@nixpkgs.nixlore.dev>
In-Reply-To: <566468@nixpkgs.nixlore.dev>
References: <566468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566468/commits/0b90a3caf50f3d9c42e8dbb1fcda55f651f1430f
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywayland/default.nix       | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pywayland/default.nix b/pkgs/development/python-modules/pywayland/default.nix
index add93074f19b..37f43c507bc8 100644
--- a/pkgs/development/python-modules/pywayland/default.nix
+++ b/pkgs/development/python-modules/pywayland/default.nix
@@ -5,32 +5,34 @@
   python,
   cffi,
   pkg-config,
+  setuptools,
   wayland,
+  wayland-protocols,
   wayland-scanner,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pywayland";
-  version = "0.4.18";
-  format = "setuptools";
+  version = "0.4.19";
+  pyproject = true;
+  build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-WYreAng6rQWjKPZjtRtpTFq2i9XR4JJsDaPFISxWZTM=";
+    hash = "sha256-nYR49bDfNUAzPM+FpV/os0FQssKMaFgF3p/6hViYVJ4=";
   };
 
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ wayland-scanner ];
+  nativeBuildInputs = [
+    wayland-protocols
+    wayland-scanner
+  ];
   propagatedNativeBuildInputs = [ cffi ];
   buildInputs = [ wayland ];
   propagatedBuildInputs = [ cffi ];
   nativeCheckInputs = [ pytestCheckHook ];
 
-  postBuild = ''
-    ${python.pythonOnBuildForHost.interpreter} pywayland/ffi_build.py
-  '';
-
   # Tests need this to create sockets
   preCheck = ''
     export XDG_RUNTIME_DIR="$PWD"
