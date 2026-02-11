From: "PedroBrantes" <58346706+PedroBrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.presidio-anonymizer: init at 2.2.360
Date: Wed, 11 Feb 2026 01:50:09 +0000
Message-ID: <489276.patch.ac0971c6d1e5@nixpkgs.nixlore.dev>
In-Reply-To: <489276@nixpkgs.nixlore.dev>
References: <489276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276/commits/ac0971c6d1e55833193baf1f7052bcfbefee9e3f
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../presidio-anonymizer/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/presidio-anonymizer/default.nix

diff --git a/pkgs/development/python-modules/presidio-anonymizer/default.nix b/pkgs/development/python-modules/presidio-anonymizer/default.nix
new file mode 100644
index 000000000000..9ba5d36a3dbc
--- /dev/null
+++ b/pkgs/development/python-modules/presidio-anonymizer/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+, poetry-core
+, presidio-analyzer
+, spacy
+, cryptography
+}:
+
+buildPythonPackage rec {
+  pname = "presidio-anonymizer";
+  version = "2.2.360";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "presidio";
+    tag = "${version}";
+    hash = "sha256-q5QS1BYcOPoAfC+D5lPW1h6mqhXrr/QMO39gP7tQO0I=";
+  };
+
+  sourceRoot = "${src.name}/presidio-anonymizer";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"cryptography (<44.1)"' '"cryptography"'
+  '';
+
+  build-system = [
+    setuptools
+    wheel
+    poetry-core
+  ];
+
+  dependencies = [
+    presidio-analyzer
+    spacy
+    cryptography
+  ];
+
+  pythonImportsCheck = [ "presidio_anonymizer" ];
+
+  meta = {
+    description = "PII anonymization module";
+    homepage = "https://github.com/microsoft/presidio";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ brantes ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61d47de201f2..619944db6477 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12459,6 +12459,8 @@ self: super: with self; {
 
   presidio-analyzer = callPackage ../development/python-modules/presidio-analyzer { };
 
+  presidio-anonymizer = callPackage ../development/python-modules/presidio-anonymizer { };
+
   prawcore = callPackage ../development/python-modules/prawcore { };
 
   prayer-times-calculator-offline =
