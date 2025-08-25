From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ProgettiHWSW: init at 0.1.3
Date: Mon, 25 Aug 2025 03:23:29 +0000
Message-ID: <436662.patch.0ac69f3604e8@nixpkgs.nixlore.dev>
In-Reply-To: <436662@nixpkgs.nixlore.dev>
References: <436662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436662/commits/0ac69f3604e865e77b7f65bdc129d1af0fdba151
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/progettihwsw/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/progettihwsw/default.nix

diff --git a/pkgs/development/python-modules/progettihwsw/default.nix b/pkgs/development/python-modules/progettihwsw/default.nix
new file mode 100644
index 000000000000..965d02274742
--- /dev/null
+++ b/pkgs/development/python-modules/progettihwsw/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  lxml,
+}:
+
+buildPythonPackage rec {
+  pname = "progettihwsw";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ardaseremet";
+    repo = "progettihwsw";
+    tag = version;
+    hash = "sha256-9dpZyQ7i3WNdDVyEBLz4bJcWF1Ap7SH089PXWYI6UOA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    lxml
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "ProgettiHWSW" ];
+
+  meta = {
+    description = "Controls ProgettiHWSW relay boards";
+    homepage = "https://github.com/ardaseremet/progettihwsw";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e8e93b25913..d9cc217aa699 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12026,6 +12026,8 @@ self: super: with self; {
 
   prodict = callPackage ../development/python-modules/prodict { };
 
+  progettihwsw = callPackage ../development/python-modules/progettihwsw { };
+
   proglog = callPackage ../development/python-modules/proglog { };
 
   progress = callPackage ../development/python-modules/progress { };
