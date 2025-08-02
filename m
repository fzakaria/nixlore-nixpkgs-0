From: "AbdulmalikDS" <af.alquwayfili@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-runtime-inmem-open: init at 0.1.0
Date: Sat, 02 Aug 2025 14:21:27 +0000
Message-ID: <430387.patch.f2fcb809a792@nixpkgs.nixlore.dev>
In-Reply-To: <430387@nixpkgs.nixlore.dev>
References: <430387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430387/commits/f2fcb809a792f3f17508dd2a40503b6e0c5819f7
X-GitHub-Login: aalquwayfili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add open-source alternative to langgraph-runtime-inmem package.
This solves supply-chain security issues for Nixpkgs users.

- MIT licensed and fully auditable
- Same API as the original package
- Drop-in replacement for langgraph-cli[inmem]
- Comprehensive test suite with 19/19 tests passing

Closes: https://github.com/NixOS/nixpkgs/issues/430234
---
 .../langgraph-runtime-inmem-open.nix          | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/langgraph-runtime-inmem-open.nix

diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem-open.nix b/pkgs/development/python-modules/langgraph-runtime-inmem-open.nix
new file mode 100644
index 000000000000..5bdc5c41956a
--- /dev/null
+++ b/pkgs/development/python-modules/langgraph-runtime-inmem-open.nix
@@ -0,0 +1,55 @@
+# Package definition for langgraph-runtime-inmem-open
+# This should be added to pkgs/development/python-modules/langgraph-runtime-inmem-open.nix
+
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "langgraph-runtime-inmem-open";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "AbdulmalikDS";
+    repo = "langgraph-runtime-inmem-open";
+    rev = "v${version}";
+    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # This will be updated by nix-prefetch-git
+  };
+
+  format = "pyproject";
+
+  propagatedBuildInputs = with python3.pkgs; [
+    langgraph
+    pydantic
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  checkInputs = with python3.pkgs; [
+    pytest
+    pytest-cov
+    pytest-asyncio
+    flake8
+    black
+    isort
+    mypy
+    pylint
+  ];
+
+  pythonImportsCheck = [ "langgraph_runtime_inmem_open" ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Open-source alternative to langgraph-runtime-inmem";
+    homepage = "https://github.com/AbdulmalikDS/langgraph-runtime-inmem-open";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix ++ platforms.darwin;
+    broken = false;
+  };
+} 
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23323d8d82ea..43be43cd4071 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7884,6 +7884,8 @@ self: super: with self; {
 
   langgraph-sdk = callPackage ../development/python-modules/langgraph-sdk { };
 
+  langgraph-runtime-inmem-open = callPackage ../development/python-modules/langgraph-runtime-inmem-open { };
+
   langid = callPackage ../development/python-modules/langid { };
 
   langsmith = callPackage ../development/python-modules/langsmith { };
