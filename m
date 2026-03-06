From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bodegha: init at 1.0.2
Date: Fri, 06 Mar 2026 13:49:16 +0000
Message-ID: <497227.patch.7a9be8842816@nixpkgs.nixlore.dev>
In-Reply-To: <497227@nixpkgs.nixlore.dev>
References: <497227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497227/commits/7a9be884281667f7313e75d9def697cc843c76d0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bodegha/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/bo/bodegha/package.nix

diff --git a/pkgs/by-name/bo/bodegha/package.nix b/pkgs/by-name/bo/bodegha/package.nix
new file mode 100644
index 000000000000..5ce6fd86b293
--- /dev/null
+++ b/pkgs/by-name/bo/bodegha/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "bodegha";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sgl-umons";
+    repo = "BoDeGHa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iqVblTfnOa5CouRgjALK/MLFMRnOeS2rSWd+Mjz/qX8=";
+  };
+
+  postPatch = ''
+    # Remove an unneeded dependency
+    # argparse is a Python standard module (Python > 3.2).
+    substituteInPlace setup.py \
+      --replace-fail "'argparse >= 1.1'," ""
+    substituteInPlace setup.py \
+      --replace-fail "python-levenshtein" "levenshtein"
+  '';
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  pythonRelaxDeps = [ "scikit-learn" ];
+
+  dependencies = with python3Packages; [
+    numpy
+    pandas
+    python-dateutil
+    levenshtein
+    scikit-learn
+    setuptools
+    tqdm
+    urllib3
+  ];
+
+  pythonImportsCheck = [
+    "bodegha"
+  ];
+
+  meta = {
+    description = "A python tool to predict the identity type in github activities (Human,Bot)";
+    homepage = "https://github.com/sgl-umons/BoDeGHa";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "bodegha";
+  };
+})
