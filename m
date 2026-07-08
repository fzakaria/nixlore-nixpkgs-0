From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyaqvify: init at 0.0.12
Date: Wed, 08 Jul 2026 20:56:01 +0000
Message-ID: <539715.patch.38e9cfaceedb@nixpkgs.nixlore.dev>
In-Reply-To: <539715@nixpkgs.nixlore.dev>
References: <539715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539715/commits/38e9cfaceedb0f8e28604eb87376c46192e6249f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyaqvify/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyaqvify/default.nix

diff --git a/pkgs/development/python-modules/pyaqvify/default.nix b/pkgs/development/python-modules/pyaqvify/default.nix
new file mode 100644
index 000000000000..bd76815e5cc9
--- /dev/null
+++ b/pkgs/development/python-modules/pyaqvify/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyaqvify";
+  version = "0.0.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "astrandb";
+    repo = "pyaqvify";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZSSr7cWDvPxVq8YIqCPpE+nxrk/UHuNGZ/muyiGyp/c=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  pythonImportsCheck = [ "pyaqvify" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Python async library for Aqvify integration with Home Assistant";
+    homepage = "https://github.com/astrandb/pyaqvify";
+    changelog = "https://github.com/astrandb/pyaqvify/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5108c480dd04..498b2badb153 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14024,6 +14024,8 @@ self: super: with self; {
 
   pyaprilaire = callPackage ../development/python-modules/pyaprilaire { };
 
+  pyaqvify = callPackage ../development/python-modules/pyaqvify { };
+
   pyarlo = callPackage ../development/python-modules/pyarlo { };
 
   pyarr = callPackage ../development/python-modules/pyarr { };
