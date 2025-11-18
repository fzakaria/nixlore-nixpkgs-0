From: "Carman Fu" <huivioemp1bs@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.streamlit-searchbox: init at 0.1.23
Date: Tue, 18 Nov 2025 05:16:10 +0000
Message-ID: <462781.patch.3eff69762af9@nixpkgs.nixlore.dev>
In-Reply-To: <462781@nixpkgs.nixlore.dev>
References: <462781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462781/commits/3eff69762af9d53d108a8430386ff5ac7547ad1f
X-GitHub-Login: Futarimiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../streamlit-searchbox/default.nix           | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-searchbox/default.nix

diff --git a/pkgs/development/python-modules/streamlit-searchbox/default.nix b/pkgs/development/python-modules/streamlit-searchbox/default.nix
new file mode 100644
index 000000000000..43c1112ac6ea
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-searchbox/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  streamlit,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "streamlit-searchbox";
+  version = "0.1.23";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "m-wrzr";
+    repo = "streamlit-searchbox";
+    rev = "c770f6d126945e357664c2cf40b03b7c0c660713";
+    hash = "sha256-Y60R3QFoy3fey2ZdkKKJu7/zx9ooO/zllZgnjGI2wvU=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ streamlit ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "streamlit_searchbox" ];
+
+  meta = {
+    description = "Streamlit component for dynamic searchboxes with autocomplete";
+    homepage = "https://github.com/m-wrzr/streamlit-searchbox";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.carman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79d3dc79a613..47abc217fe91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17970,6 +17970,8 @@ self: super: with self; {
 
   streamlit = callPackage ../development/python-modules/streamlit { };
 
+  streamlit-searchbox = callPackage ../development/python-modules/streamlit-searchbox { };
+
   streamz = callPackage ../development/python-modules/streamz { };
 
   strenum = callPackage ../development/python-modules/strenum { };
