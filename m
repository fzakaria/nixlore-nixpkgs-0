From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nanomsg: rename from nanomsg-python
Date: Wed, 25 Nov 2026 21:22:28 +0000
Message-ID: <593289.patch.1f79ad2b533b@nixpkgs.nixlore.dev>
In-Reply-To: <593289@nixpkgs.nixlore.dev>
References: <593289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593289/commits/1f79ad2b533bc162573e6f99e992584026c829bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit f89d0010e5931481b76da72916d63aa74696d23e)
---
 .../python-modules/nanomsg-python/default.nix | 36 -------------------
 .../python-modules/nanomsg/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 38 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/nanomsg-python/default.nix
 create mode 100644 pkgs/development/python-modules/nanomsg/default.nix

diff --git a/pkgs/development/python-modules/nanomsg-python/default.nix b/pkgs/development/python-modules/nanomsg-python/default.nix
deleted file mode 100644
index 738497538acb..000000000000
--- a/pkgs/development/python-modules/nanomsg-python/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  nanomsg,
-  setuptools,
-}:
-
-buildPythonPackage {
-  pname = "nanomsg-python";
-  version = "1.0.20190114";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tonysimpson";
-    repo = "nanomsg-python";
-    rev = "3acd9160f90f91034d4a43ce603aaa19fbaf1f2e";
-    hash = "sha256-NHurZWiW/Csp6NyuSV+oD16+L2uPUZWGzb2nWi9b/uE=";
-  };
-
-  build-system = [ setuptools ];
-
-  buildInputs = [ nanomsg ];
-
-  # Tests requires network connections
-  doCheck = false;
-
-  pythonImportsCheck = [ "nanomsg" ];
-
-  meta = {
-    description = "Bindings for nanomsg";
-    homepage = "https://github.com/tonysimpson/nanomsg-python";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bgamari ];
-  };
-}
diff --git a/pkgs/development/python-modules/nanomsg/default.nix b/pkgs/development/python-modules/nanomsg/default.nix
new file mode 100644
index 000000000000..f39e3b1fbfd8
--- /dev/null
+++ b/pkgs/development/python-modules/nanomsg/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nanomsg,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "nanomsg";
+  version = "1.0-unstable-2018-05-28";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tonysimpson";
+    repo = "nanomsg-python";
+    rev = "3acd9160f90f91034d4a43ce603aaa19fbaf1f2e";
+    hash = "sha256-NHurZWiW/Csp6NyuSV+oD16+L2uPUZWGzb2nWi9b/uE=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ nanomsg ];
+
+  # Tests requires network connections
+  doCheck = false;
+
+  pythonImportsCheck = [ "nanomsg" ];
+
+  meta = {
+    description = "Bindings for nanomsg";
+    homepage = "https://github.com/tonysimpson/nanomsg-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bgamari ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index adec70215159..8abf1938e782 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -473,6 +473,7 @@ mapAliases {
   mypermobil = throw "'mypermobil' was removed because Home Assistant dropped the integration"; # added 2026-08-05
   mysql-connector = mysql-connector-python; # added 2026-06-21
   myst-docutils = warnAlias "'myst-docutils' has been removed as it was identical to 'myst-parser'" myst-parser;
+  nanomsg-python = warnAlias "'nanomsg-python' has been renamed to 'nanomsg'" nanomsg; # added 2026-11-25
   napari-npe2 = warnAlias "napari-npe2 has been renamed to 'npe2'" npe2; # added 2026-07-28
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
   netbox-attachments = throw "'netbox-attachments' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..ea265f11cab2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12077,7 +12077,7 @@ self: super: with self; {
 
   nanoleaf = callPackage ../development/python-modules/nanoleaf { };
 
-  nanomsg-python = callPackage ../development/python-modules/nanomsg-python {
+  nanomsg = callPackage ../development/python-modules/nanomsg {
     inherit (pkgs) nanomsg;
   };
 
