From: =?utf-8?q?Ruben_B=C3=B8rseth?= <rubbr@sundhedsdata.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.hgvs: init at 1.5.7
Date: Thu, 17 Sep 2026 13:49:13 +0000
Message-ID: <564215.patch.0e2405a6ccb9@nixpkgs.nixlore.dev>
In-Reply-To: <564215@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215/commits/0e2405a6ccb9834b00282357f1ab9b66b9cbbe60
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hgvs/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/hgvs/default.nix

diff --git a/pkgs/development/python-modules/hgvs/default.nix b/pkgs/development/python-modules/hgvs/default.nix
new file mode 100644
index 000000000000..ca164ea04370
--- /dev/null
+++ b/pkgs/development/python-modules/hgvs/default.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitHub,
+  bioutils,
+  biocommons-seqrepo,
+  buildPythonPackage,
+  setuptools,
+  setuptools-scm,
+  attrs,
+  requests,
+  ipython,
+  configparser,
+  importlib-resources,
+  parsley,
+  psycopg2,
+  lib,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "hgvs";
+  version = "1.5.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "biocommons";
+    repo = "hgvs";
+    tag = finalAttrs.version;
+    hash = "sha256-vW/gsLDq2wbvqa3535WLPy/qbSEIhXS/3tBU2CHy4P8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    attrs
+    requests
+    bioutils
+    biocommons-seqrepo
+    ipython
+    configparser
+    importlib-resources
+    parsley
+    psycopg2
+  ];
+
+  pythonImportsCheck = [ "hgvs" ];
+
+  meta = {
+    changelog = "https://github.com/biocommons/hgvs/releases/tag/${finalAttrs.src.tag}";
+    description = "Python library to parse, format, validate, normalize, and map sequence variants according to HGVS Nomenclature";
+    homepage = "https://hgvs-nomenclature.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rub-br ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa9bd083d549..1be6eb2baf14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7659,6 +7659,8 @@ self: super: with self; {
 
   hg-git = callPackage ../development/python-modules/hg-git { };
 
+  hgvs = callPackage ../development/python-modules/hgvs { };
+
   hibpwned = callPackage ../development/python-modules/hibpwned { };
 
   hickle = callPackage ../development/python-modules/hickle { };
