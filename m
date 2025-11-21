From: "Carman Fu" <huivioemp1bs@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.streamlit-javascript: init at 0.1.5
Date: Fri, 21 Nov 2025 05:35:38 +0000
Message-ID: <463643.patch.12419fa19cd3@nixpkgs.nixlore.dev>
In-Reply-To: <463643@nixpkgs.nixlore.dev>
References: <463643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463643/commits/12419fa19cd34792ed5cefc9181749d40c9f9a8d
X-GitHub-Login: Futarimiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../streamlit-javascript/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-javascript/default.nix

diff --git a/pkgs/development/python-modules/streamlit-javascript/default.nix b/pkgs/development/python-modules/streamlit-javascript/default.nix
new file mode 100644
index 000000000000..ef2f89aa1a4b
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-javascript/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  streamlit,
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit-javascript";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-naUXZSKgrPLDnTsL7J+Fb92Oo8cLsQZoQaVGqxNIrh0=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ streamlit ];
+
+  pythonImportsCheck = [ "streamlit_javascript" ];
+
+  meta = {
+    description = "Streamlit component to execute javascript code";
+    homepage = "https://github.com/thunderbug1/streamlit-javascript";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.carman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79d3dc79a613..bdf9fdfe1899 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17970,6 +17970,8 @@ self: super: with self; {
 
   streamlit = callPackage ../development/python-modules/streamlit { };
 
+  streamlit-javascript = callPackage ../development/python-modules/streamlit-javascript { };
+
   streamz = callPackage ../development/python-modules/streamz { };
 
   strenum = callPackage ../development/python-modules/strenum { };
