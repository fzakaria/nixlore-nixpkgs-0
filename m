From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] python3Packages.resize-image: init at 0.4.0
Date: Sun, 27 Sep 2026 16:36:40 +0000
Message-ID: <567554.patch.63b99ccb68de@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/63b99ccb68dea3dfab982dc2d8d10cdb43b49d94
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for odl-renderer, for opendisplay stack in home-assistant.
---
 .../python-modules/resize-image/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/resize-image/default.nix

diff --git a/pkgs/development/python-modules/resize-image/default.nix b/pkgs/development/python-modules/resize-image/default.nix
new file mode 100644
index 000000000000..eeaac9ca7021
--- /dev/null
+++ b/pkgs/development/python-modules/resize-image/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pillow,
+  python-resize-image,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "resize-image";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-nlJvyKSUKUNLcleBfrNH3wKh0Q97+d8laIa5POm7IeM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pillow
+    python-resize-image
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "resize"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Commandline utility to resize an image";
+    homepage = "https://github.com/jaymu53/resize-image";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f24c5c53788b..6c3a3b02d68a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18098,6 +18098,8 @@ self: super: with self; {
 
   resend = callPackage ../development/python-modules/resend { };
 
+  resize-image = callPackage ../development/python-modules/resize-image { };
+
   resize-right = callPackage ../development/python-modules/resize-right { };
 
   resolvelib = callPackage ../development/python-modules/resolvelib { };
