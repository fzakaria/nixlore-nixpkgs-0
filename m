From: "Trent Baldwin" <trent.baldwin@crypticvector.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.minimega: init at 3.0.1
Date: Tue, 21 Jul 2026 03:38:36 +0000
Message-ID: <544060.patch.73991120004c@nixpkgs.nixlore.dev>
In-Reply-To: <544060@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060/commits/73991120004c935da89b5470c44e8b2a54886885
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/minimega/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/minimega/default.nix

diff --git a/pkgs/development/python-modules/minimega/default.nix b/pkgs/development/python-modules/minimega/default.nix
new file mode 100644
index 000000000000..8c3860904112
--- /dev/null
+++ b/pkgs/development/python-modules/minimega/default.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  setuptools,
+  minimega,
+  lib,
+}:
+buildPythonPackage (finalAttrs: {
+  inherit (minimega) pname version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/lib";
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    minimega
+  ];
+
+  preBuild = ''
+    # Generate minimega bindings from custom program
+    pyapigen -out minimega.py minimega
+    cp ../README.md .
+    cp ../VERSION .
+  '';
+
+  meta = {
+    description = "Python bindings for minimega";
+    homepage = "https://www.sandia.gov/minimega/";
+    changelog = "https://github.com/sandia-minimega/minimega/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tbaldwin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..eff70430cb15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10493,6 +10493,8 @@ self: super: with self; {
 
   minimal-snowplow-tracker = callPackage ../development/python-modules/minimal-snowplow-tracker { };
 
+  minimega = callPackage ../development/python-modules/minimega { minimega = pkgs.minimega; };
+
   minimock = callPackage ../development/python-modules/minimock { };
 
   mininet-python = (toPythonModule (pkgs.mininet.override { python3 = python; })).py;
