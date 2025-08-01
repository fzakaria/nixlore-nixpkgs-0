From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asncounter: init at 0.5.0
Date: Fri, 01 Aug 2025 11:38:21 +0000
Message-ID: <430093.patch.14e80f8147c9@nixpkgs.nixlore.dev>
In-Reply-To: <430093@nixpkgs.nixlore.dev>
References: <430093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430093/commits/14e80f8147c9567ce57ebcd93d3c7149e8501a95
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asncounter/default.nix     | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/asncounter/default.nix

diff --git a/pkgs/development/python-modules/asncounter/default.nix b/pkgs/development/python-modules/asncounter/default.nix
new file mode 100644
index 000000000000..82e243bf326a
--- /dev/null
+++ b/pkgs/development/python-modules/asncounter/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitLab,
+  buildPackages,
+  installShellFiles,
+  buildPythonPackage,
+  setuptools,
+  setuptools-scm,
+  pyasn,
+  manhole,
+  netaddr,
+  scapy,
+  prometheus-client,
+  pytestCheckHook,
+
+  # Whether to enable all optional dependencies
+  withFull ? true,
+  enableManPages ? buildPackages.pandoc.compiler.bootstrapAvailable,
+}:
+
+buildPythonPackage rec {
+  pname = "asncounter";
+  version = "0.5.0";
+
+  src = fetchFromGitLab {
+    owner = "anarcat";
+    repo = "asncounter";
+    tag = version;
+    hash = "sha256-aFnxPc1qLIBzN3fKaGhcqF4z1TIToeSONJd0VgaMchQ=";
+  };
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = lib.optionals enableManPages [
+    buildPackages.pandoc
+    installShellFiles
+  ];
+
+  dependencies = [
+    pyasn
+  ]
+  # TODO(@sternenseemann): switch could be per dependency…
+  ++ lib.optionals withFull optional-dependencies.full;
+
+  optional-dependencies.full = [
+    manhole
+    netaddr
+    scapy
+    prometheus-client
+  ];
+
+  # see debian/rules
+  postInstall = lib.optionals enableManPages ''
+    pandoc --standalone --to man asncounter.1.md > asncounter.1
+    installManPage asncounter.1
+  '';
+
+  doCheck = true;
+  checkInputs = optional-dependencies.full;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Count the number of hits per autonomous system number (ASN) and related network blocks";
+    homepage = "https://gitlab.com/anarcat/asncounter";
+    changelog = "https://gitlab.com/anarcat/asncounter/-/blob/${version}/debian/changelog?ref_type=tags";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.sternenseemann ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4ab7a2dff14..5cef25f3560a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -957,6 +957,8 @@ self: super: with self; {
 
   asn1tools = callPackage ../development/python-modules/asn1tools { };
 
+  asncounter = callPackage ../development/python-modules/asncounter { };
+
   aspectlib = callPackage ../development/python-modules/aspectlib { };
 
   aspell-python = callPackage ../development/python-modules/aspell-python { };
