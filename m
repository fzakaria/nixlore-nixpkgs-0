From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.owlrl: init at 7.6.2
Date: Sun, 16 Aug 2026 22:53:45 +0000
Message-ID: <553463.patch.f08ea2bb05c0@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/f08ea2bb05c06854c6aa3d800249f872228285d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation of the OWL2 RL Profile

https://github.com/RDFLib/OWL-RL
---
 .../python-modules/owlrl/default.nix          | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/owlrl/default.nix

diff --git a/pkgs/development/python-modules/owlrl/default.nix b/pkgs/development/python-modules/owlrl/default.nix
new file mode 100644
index 000000000000..9c9305c66d20
--- /dev/null
+++ b/pkgs/development/python-modules/owlrl/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  poetry-core,
+  pyoxigraph,
+  pytestCheckHook,
+  rdflib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "owlrl";
+  version = "7.6.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "RDFLib";
+    repo = "OWL-RL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8P8Iuyj1WqEVx0eYxrdj1X/NpqDfBewhf/Yjn8sCO+U=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ rdflib ];
+
+  optional-dependencies = {
+    oxigraph = [ pyoxigraph ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "owlrl" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of the OWL2 RL Profile";
+    homepage = "https://github.com/RDFLib/OWL-RL";
+    changelog = "https://github.com/RDFLib/OWL-RL/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.w3c;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 926cde887290..47a3be6e45d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12978,6 +12978,8 @@ self: super: with self; {
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
 
+  owlrl = callPackage ../development/python-modules/owlrl { };
+
   owslib = callPackage ../development/python-modules/owslib { };
 
   oyaml = callPackage ../development/python-modules/oyaml { };
