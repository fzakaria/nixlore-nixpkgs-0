From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skills-ref: init at 0.1.0-unstable-2026-02-15
Date: Mon, 19 Jan 2026 15:12:44 +0000
Message-ID: <481655.patch.4e3dc8d75c33@nixpkgs.nixlore.dev>
In-Reply-To: <481655@nixpkgs.nixlore.dev>
References: <481655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481655/commits/4e3dc8d75c3381bba248adc3af10306a0a53ab8e
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For lack of release tags it pins a revision.
---
 pkgs/by-name/sk/skills-ref/package.nix        |  1 +
 .../python-modules/skills-ref/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sk/skills-ref/package.nix
 create mode 100644 pkgs/development/python-modules/skills-ref/default.nix

diff --git a/pkgs/by-name/sk/skills-ref/package.nix b/pkgs/by-name/sk/skills-ref/package.nix
new file mode 100644
index 000000000000..153d2814deab
--- /dev/null
+++ b/pkgs/by-name/sk/skills-ref/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication skills-ref
diff --git a/pkgs/development/python-modules/skills-ref/default.nix b/pkgs/development/python-modules/skills-ref/default.nix
new file mode 100644
index 000000000000..df7daf962c08
--- /dev/null
+++ b/pkgs/development/python-modules/skills-ref/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  hatchling,
+  nix-update-script,
+  strictyaml,
+}:
+
+buildPythonPackage {
+  pname = "skills-ref";
+  version = "0.1.0-unstable-2026-02-15";
+  __structuredAttrs = true;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "agentskills";
+    repo = "agentskills";
+    rev = "492e1b71046249d085444cad81d47985836c451b";
+    hash = "sha256-1yWmiz9x5cOtSybkT3YVDYhVj2XUm3NL3IvgrStuf4s=";
+  };
+  sourceRoot = "source/skills-ref";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    strictyaml
+  ];
+
+  pythonImportsCheck = [ "skills_ref" ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Reference library for Agent Skills";
+    homepage = "https://github.com/agentskills/agentskills";
+    license = lib.licenses.asl20;
+    mainProgram = "skills-ref";
+    maintainers = with lib.maintainers; [ steveej ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23bf968e1134..a3faf183946a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17402,6 +17402,8 @@ self: super: with self; {
 
   skidl = callPackage ../development/python-modules/skidl { };
 
+  skills-ref = callPackage ../development/python-modules/skills-ref { };
+
   skl2onnx = callPackage ../development/python-modules/skl2onnx { };
 
   sklearn-compat = callPackage ../development/python-modules/sklearn-compat { };
