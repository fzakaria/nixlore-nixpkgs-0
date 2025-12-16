From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.urlscan-python: init at 0.0.1
Date: Tue, 16 Dec 2025 08:51:12 +0000
Message-ID: <471293.patch.266080c9a99b@nixpkgs.nixlore.dev>
In-Reply-To: <471293@nixpkgs.nixlore.dev>
References: <471293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471293/commits/266080c9a99b00e71990f8ed350d7cf1e7695680
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python API client for urlscan.io

https://github.com/urlscan/urlscan-python/
---
 .../python-modules/urlscan-python/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/urlscan-python/default.nix

diff --git a/pkgs/development/python-modules/urlscan-python/default.nix b/pkgs/development/python-modules/urlscan-python/default.nix
new file mode 100644
index 000000000000..679471a1917c
--- /dev/null
+++ b/pkgs/development/python-modules/urlscan-python/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+  pytest-freezer,
+  pytest-httpserver,
+  pytest-randomly,
+  pytest-timeout,
+  pytestCheckHook,
+  uv-dynamic-versioning,
+}:
+
+buildPythonPackage rec {
+  pname = "urlscan-python";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "urlscan";
+    repo = "urlscan-python";
+    tag = "v${version}";
+    hash = "sha256-HkovBmmVvUYA5U43w5TUOcwhZAN/0o0BETd1s9R940w=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [ httpx ];
+
+  nativeCheckInputs = [
+    pytest-freezer
+    pytest-httpserver
+    pytest-randomly
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "urlscan" ];
+
+  meta = {
+    description = "Python API client for urlscan.io";
+    homepage = "https://github.com/urlscan/urlscan-python/";
+    changelog = "https://github.com/urlscan/urlscan-python/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45281040bfd8..0d7156fa1866 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20031,6 +20031,8 @@ self: super: with self; {
 
   urlpy = callPackage ../development/python-modules/urlpy { };
 
+  urlscan-python = callPackage ../development/python-modules/urlscan-python { };
+
   urwid = callPackage ../development/python-modules/urwid { };
 
   urwid-readline = callPackage ../development/python-modules/urwid-readline { };
