From: "PedroBrantes" <58346706+PedroBrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.presidio-analyzer: init at 2.2.360
Date: Wed, 11 Feb 2026 01:50:08 +0000
Message-ID: <489276.patch.f859b6c08ce5@nixpkgs.nixlore.dev>
In-Reply-To: <489276@nixpkgs.nixlore.dev>
References: <489276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276/commits/f859b6c08ce5c054eeea496ac03e4298c6e9591e
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../presidio-analyzer/default.nix             | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/presidio-analyzer/default.nix

diff --git a/pkgs/development/python-modules/presidio-analyzer/default.nix b/pkgs/development/python-modules/presidio-analyzer/default.nix
new file mode 100644
index 000000000000..04421e0f0207
--- /dev/null
+++ b/pkgs/development/python-modules/presidio-analyzer/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+, poetry-core
+, phonenumbers
+, pyyaml
+, regex
+, spacy
+, tldextract
+}:
+
+buildPythonPackage rec {
+  pname = "presidio-analyzer";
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
+  sourceRoot = "${src.name}/presidio-analyzer";
+
+  build-system = [
+    setuptools
+    wheel
+    poetry-core
+  ];
+
+  dependencies = [
+    phonenumbers
+    pyyaml
+    regex
+    spacy
+    tldextract
+  ];
+
+  pythonImportsCheck = [ "presidio_analyzer" ];
+
+  meta = {
+    description = "PII analysis and detection tool";
+    homepage = "https://github.com/microsoft/presidio";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ brantes ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dac0131f5d8..61d47de201f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12457,6 +12457,8 @@ self: super: with self; {
 
   praw = callPackage ../development/python-modules/praw { };
 
+  presidio-analyzer = callPackage ../development/python-modules/presidio-analyzer { };
+
   prawcore = callPackage ../development/python-modules/prawcore { };
 
   prayer-times-calculator-offline =
