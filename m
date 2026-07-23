From: "ryan" <ryanmoodie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.rush: init at 2021.4.0
Date: Thu, 23 Jul 2026 21:02:38 +0000
Message-ID: <545028.patch.b289f9764f7a@nixpkgs.nixlore.dev>
In-Reply-To: <545028@nixpkgs.nixlore.dev>
References: <545028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545028/commits/b289f9764f7a5d35808f462e14e02d353f0fcec2
X-GitHub-Login: eidoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rush/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/rush/default.nix

diff --git a/pkgs/development/python-modules/rush/default.nix b/pkgs/development/python-modules/rush/default.nix
new file mode 100644
index 000000000000..20ce4df0b25d
--- /dev/null
+++ b/pkgs/development/python-modules/rush/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+  wheel,
+
+  # dependencies
+  attrs,
+}:
+
+buildPythonPackage (finalAttrs: {
+
+  pname = "rush";
+
+  version = "2021.4.0";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-gYYkB18DE/ZKTDi6YrxKZSbuMbRjmQyK6/A6mPWq8mQ=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    attrs
+  ];
+
+  meta = {
+    changelog = "https://rush.readthedocs.io/en/latest/releases/${finalAttrs.version}.html";
+    description = "Python libary for rate limiting";
+    homepage = "https://rush.readthedocs.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eidoom ];
+  };
+
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fdd14f77a1b..f22f483105c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18030,6 +18030,8 @@ self: super: with self; {
 
   runtype = callPackage ../development/python-modules/runtype { };
 
+  rush = callPackage ../development/python-modules/rush { };
+
   russound = callPackage ../development/python-modules/russound { };
 
   rustworkx = callPackage ../development/python-modules/rustworkx { };
