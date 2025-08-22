From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rfk101py: init at 0.0.1
Date: Fri, 22 Aug 2025 07:18:42 +0000
Message-ID: <435800.patch.f51a786cff26@nixpkgs.nixlore.dev>
In-Reply-To: <435800@nixpkgs.nixlore.dev>
References: <435800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435800/commits/f51a786cff2607ecd4c6653d909908ef65004227
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rfk101py/default.nix       | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/rfk101py/default.nix

diff --git a/pkgs/development/python-modules/rfk101py/default.nix b/pkgs/development/python-modules/rfk101py/default.nix
new file mode 100644
index 000000000000..ff0beda1ef12
--- /dev/null
+++ b/pkgs/development/python-modules/rfk101py/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rfk101py";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-O8W404opbjH4AIUAfM01xrzXM/2WzU6q7uxM5ySgdhg=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "rfk101py" ];
+
+  meta = {
+    description = "RFK101 Proximity card reader over Ethernet";
+    homepage = "https://github.com/dubnom/rfk101py";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aafdab065454..efcd83462105 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15804,6 +15804,8 @@ self: super: with self; {
 
   rfcat = callPackage ../development/python-modules/rfcat { };
 
+  rfk101py = callPackage ../development/python-modules/rfk101py { };
+
   rflink = callPackage ../development/python-modules/rflink { };
 
   rgpio = toPythonModule (
