From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zalgolib: init at 0.2.2
Date: Sat, 30 May 2026 20:52:07 +0000
Message-ID: <526124.patch.93f2de3f86f2@nixpkgs.nixlore.dev>
In-Reply-To: <526124@nixpkgs.nixlore.dev>
References: <526124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526124/commits/93f2de3f86f2274e7633859f9c4ec5bb00d15e98
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python library for Zalgo

https://pypi.org/project/zalgolib
---
 .../python-modules/zalgolib/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/zalgolib/default.nix

diff --git a/pkgs/development/python-modules/zalgolib/default.nix b/pkgs/development/python-modules/zalgolib/default.nix
new file mode 100644
index 000000000000..bc0e728108be
--- /dev/null
+++ b/pkgs/development/python-modules/zalgolib/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zalgolib";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ne2gT5OBoKkNZP70DjUZSE8n2HNvdgb/PSLdDrF+fs0=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Module has no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "zalgolib" ];
+
+  meta = {
+    description = "Python library for Zalgo";
+    homepage = "https://pypi.org/project/zalgolib";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2803ff10fc33..35e98b00890e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21870,6 +21870,8 @@ self: super: with self; {
 
   zadnegoale = callPackage ../development/python-modules/zadnegoale { };
 
+  zalgolib = callPackage ../development/python-modules/zalgolib { };
+
   zamg = callPackage ../development/python-modules/zamg { };
 
   zammad-py = callPackage ../development/python-modules/zammad-py { };
