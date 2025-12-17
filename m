From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.streamlit-card: init at 1.0.2
Date: Wed, 17 Dec 2025 17:08:57 +0000
Message-ID: <471721.patch.c50113ab67ba@nixpkgs.nixlore.dev>
In-Reply-To: <471721@nixpkgs.nixlore.dev>
References: <471721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471721/commits/c50113ab67ba3219602ab226d4d32108b4b20df7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Streamlit component to make UI cards

https://github.com/gamcoh/st-card
---
 .../python-modules/streamlit-card/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/streamlit-card/default.nix

diff --git a/pkgs/development/python-modules/streamlit-card/default.nix b/pkgs/development/python-modules/streamlit-card/default.nix
new file mode 100644
index 000000000000..75a66338ed16
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit-card/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  streamlit,
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit-card";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "streamlit_card";
+    inherit version;
+    hash = "sha256-gAHNXt2Kbi2zbugfN9xkXwj3jCGiupaEAxdsaLTzPLE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ streamlit ];
+
+  pythonImportsCheck = [ "streamlit_card" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Streamlit component to make UI cards";
+    homepage = "https://github.com/gamcoh/st-card";
+    changelog = "https://github.com/gamcoh/st-card/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22f8feba5c7c..bbcbe92fd97b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18180,6 +18180,8 @@ self: super: with self; {
 
   streamlit-avatar = callPackage ../development/python-modules/streamlit-avatar { };
 
+  streamlit-card = callPackage ../development/python-modules/streamlit-card { };
+
   streamlit-folium = callPackage ../development/python-modules/streamlit-folium { };
 
   streamlit-notify = callPackage ../development/python-modules/streamlit-notify { };
