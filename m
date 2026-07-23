From: "ryan" <ryanmoodie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.represent: init at 2.1
Date: Thu, 23 Jul 2026 21:02:37 +0000
Message-ID: <545028.patch.325fd9f7d5b2@nixpkgs.nixlore.dev>
In-Reply-To: <545028@nixpkgs.nixlore.dev>
References: <545028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545028/commits/325fd9f7d5b25d3acfefd5d51cd6d8fd37a98209
X-GitHub-Login: eidoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/represent/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/represent/default.nix

diff --git a/pkgs/development/python-modules/represent/default.nix b/pkgs/development/python-modules/represent/default.nix
new file mode 100644
index 000000000000..42b954e4fd37
--- /dev/null
+++ b/pkgs/development/python-modules/represent/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+
+  pname = "Represent";
+
+  version = "2.1";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Cy0BXBTnums7Xmp7oTGpUgE/6UQzmsU4dkznKKddvKw=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  meta = {
+    changelog = "https://github.com/RazerM/represent/blob/master/CHANGELOG.md";
+    description = "Python libary to generate __repr__";
+    homepage = "https://represent.readthedocs.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eidoom ];
+  };
+
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29077fb900ff..5fdd14f77a1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17597,6 +17597,8 @@ self: super: with self; {
 
   repoze-who = callPackage ../development/python-modules/repoze-who { };
 
+  represent = callPackage ../development/python-modules/represent { };
+
   reprint = callPackage ../development/python-modules/reprint { };
 
   reproject = callPackage ../development/python-modules/reproject { };
