From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyldapsearch: init at 0.2.0
Date: Fri, 14 Aug 2026 13:32:47 +0000
Message-ID: <552650.patch.bc981ff07708@nixpkgs.nixlore.dev>
In-Reply-To: <552650@nixpkgs.nixlore.dev>
References: <552650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552650/commits/bc981ff07708dccfe960c0142836b871890ef3e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for issuing manual LDAP queries which offers bofhound
compatible output

https://github.com/Tw1sm/pyldapsearch
---
 pkgs/by-name/py/pyldapsearch/package.nix      |  1 +
 .../python-modules/pyldapsearch/default.nix   | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/py/pyldapsearch/package.nix
 create mode 100644 pkgs/development/python-modules/pyldapsearch/default.nix

diff --git a/pkgs/by-name/py/pyldapsearch/package.nix b/pkgs/by-name/py/pyldapsearch/package.nix
new file mode 100644
index 000000000000..f25615801c1b
--- /dev/null
+++ b/pkgs/by-name/py/pyldapsearch/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication pyldapsearch
diff --git a/pkgs/development/python-modules/pyldapsearch/default.nix b/pkgs/development/python-modules/pyldapsearch/default.nix
new file mode 100644
index 000000000000..b72b02350a24
--- /dev/null
+++ b/pkgs/development/python-modules/pyldapsearch/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  cffi,
+  click,
+  fetchFromGitHub,
+  hatchling,
+  impacket,
+  msldap,
+  nix-update-script,
+  pyasn1,
+  pycryptodome,
+  rich,
+  setuptools,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyldapsearch";
+  version = "0.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Tw1sm";
+    repo = "pyldapsearch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-prypaCGS2BpZGqC/3GrJoRhEhU27dsibVOy2rW+/ePs=";
+  };
+
+  pythonRelaxDeps = [ "click" ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    cffi
+    click
+    impacket
+    msldap
+    pyasn1
+    pycryptodome
+    rich
+    setuptools
+    typer
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyldapsearch" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for issuing manual LDAP queries which offers bofhound compatible output";
+    homepage = "https://github.com/Tw1sm/pyldapsearch";
+    changelog = "https://github.com/Tw1sm/pyldapsearch/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pyldapsearch";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9cb0c73e428..0706fc8c77c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14999,6 +14999,8 @@ self: super: with self; {
 
   pyld = callPackage ../development/python-modules/pyld { };
 
+  pyldapsearch = callPackage ../development/python-modules/pyldapsearch { };
+
   pyldavis = callPackage ../development/python-modules/pyldavis { };
 
   pylddwrap = callPackage ../development/python-modules/pylddwrap { };
