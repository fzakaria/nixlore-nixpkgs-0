From: "Gigahawk" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycparser-fake-libc: init at 2.21
Date: Fri, 06 Mar 2026 22:59:56 +0000
Message-ID: <497392.patch.cbfbdaf4fde2@nixpkgs.nixlore.dev>
In-Reply-To: <497392@nixpkgs.nixlore.dev>
References: <497392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497392/commits/cbfbdaf4fde292c6e149b6562c6fa019cb9ae65b
X-GitHub-Login: jchan-legendpower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pycparser-fake-libc/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycparser-fake-libc/default.nix

diff --git a/pkgs/development/python-modules/pycparser-fake-libc/default.nix b/pkgs/development/python-modules/pycparser-fake-libc/default.nix
new file mode 100644
index 000000000000..9fc0fd46a515
--- /dev/null
+++ b/pkgs/development/python-modules/pycparser-fake-libc/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pycparser-fake-libc";
+  version = "2.21";
+  pyproject = true;
+
+  # Fetching from GitHub causes headers to not be included
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pG+12tpUgYLDnaNAps1zZoUTWf+3je4nzGGdZcM6Ueg=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pycparser_fake_libc" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/ThomasGerstenberg/pycparser-fake-libc/releases/tag/v${version}";
+    description = "Pip-installable package which contains the fake libc headers from pycparser ";
+    homepage = "https://github.com/ThomasGerstenberg/pycparser-fake-libc";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.gigahawk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07f3805cb669..502d32ca3b4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13383,6 +13383,8 @@ self: super: with self; {
 
   pycparser = callPackage ../development/python-modules/pycparser { };
 
+  pycparser-fake-libc = callPackage ../development/python-modules/pycparser-fake-libc { };
+
   pycrashreport = callPackage ../development/python-modules/pycrashreport { };
 
   pycrdt = callPackage ../development/python-modules/pycrdt { };
