From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-netgear-plus: init at 0.4.7
Date: Tue, 17 Mar 2026 15:46:57 +0000
Message-ID: <500755.patch.fba821b5f986@nixpkgs.nixlore.dev>
In-Reply-To: <500755@nixpkgs.nixlore.dev>
References: <500755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500755/commits/fba821b5f98643f17e88dbb98c1d21be43c6827f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26b342e265ae932caf11cee7a3cc71e337470a0b)
---
 .../py-netgear-plus/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-netgear-plus/default.nix

diff --git a/pkgs/development/python-modules/py-netgear-plus/default.nix b/pkgs/development/python-modules/py-netgear-plus/default.nix
new file mode 100644
index 000000000000..275787b249b3
--- /dev/null
+++ b/pkgs/development/python-modules/py-netgear-plus/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  lxml,
+  requests,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-netgear-plus";
+  version = "0.4.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxey";
+    repo = "py-netgear-plus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HoHXqAqVPqaw7WkRCi5AJ2dKG8IZX7l7bTp22KZBzdU=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    lxml
+    requests
+  ];
+
+  pythonImportsCheck = [ "py_netgear_plus" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/foxey/py-netgear-plus/releases/tag/${finalAttrs.src.tag}";
+    description = "Python Library for NETGEAR Plus Switches";
+    homepage = "https://github.com/foxey/py-netgear-plus";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aiyion ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45012fc1f0af..e8e1bac97cb1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12676,6 +12676,8 @@ self: super: with self; {
 
   py-multihash = callPackage ../development/python-modules/py-multihash { };
 
+  py-netgear-plus = callPackage ../development/python-modules/py-netgear-plus { };
+
   py-nextbusnext = callPackage ../development/python-modules/py-nextbusnext { };
 
   py-nightscout = callPackage ../development/python-modules/py-nightscout { };
