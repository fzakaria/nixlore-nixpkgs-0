From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fava-dashboards: init at 1.2.0
Date: Fri, 14 Nov 2025 20:56:48 +0000
Message-ID: <461703.patch.0d3036c38f5f@nixpkgs.nixlore.dev>
In-Reply-To: <461703@nixpkgs.nixlore.dev>
References: <461703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461703/commits/0d3036c38f5f7cc191d4238f50145a554554745d
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fava-dashboards/default.nix               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/fava-dashboards/default.nix

diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
new file mode 100644
index 000000000000..9b1424be243e
--- /dev/null
+++ b/pkgs/development/python-modules/fava-dashboards/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+  beanquery,
+  fava,
+  hatch-vcs,
+  hatchling,
+  pyyaml,
+}:
+buildPythonPackage rec {
+  pname = "fava-dashboards";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andreasgerstmayr";
+    repo = "fava-dashboards";
+    rev = "v${version}";
+    hash = "sha256-0524Mx93bJ4DKTb3gYps+C7dzhzuNd7YIvqeCtZz2f0=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    beanquery
+    fava
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "fava_dashboards" ];
+
+  meta = {
+    description = "Custom Dashboards for Beancount in Fava";
+    homepage = "https://github.com/andreasgerstmayr/fava-dashboards";
+    changelog = "https://github.com/andreasgerstmayr/fava-dashboards/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e528c484922a..3039c7f09d2b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5204,6 +5204,8 @@ self: super: with self; {
 
   fava = callPackage ../development/python-modules/fava { };
 
+  fava-dashboards = callPackage ../development/python-modules/fava-dashboards { };
+
   favicon = callPackage ../development/python-modules/favicon { };
 
   fe25519 = callPackage ../development/python-modules/fe25519 { };
