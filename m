From: "Matt Rixman" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.britive: init at 2.25.0
Date: Tue, 12 Aug 2025 17:23:15 +0000
Message-ID: <433145.patch.46f15e98eb9e@nixpkgs.nixlore.dev>
In-Reply-To: <433145@nixpkgs.nixlore.dev>
References: <433145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433145/commits/46f15e98eb9eb4a421a6ac9aecce9c76d948489b
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/britive/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/britive/default.nix

diff --git a/pkgs/development/python-modules/britive/default.nix b/pkgs/development/python-modules/britive/default.nix
new file mode 100644
index 000000000000..683a95b48919
--- /dev/null
+++ b/pkgs/development/python-modules/britive/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  jmespath,
+}:
+
+buildPythonPackage rec {
+  pname = "britive";
+  version = "4.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "britive";
+    repo = "python-sdk";
+    tag = "v${version}";
+    hash = "sha256-FHKcYcvaO0KTGmTVMcJNzG1Yw8O0a0OBhYZmiYFbo14=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    jmespath
+  ];
+
+  # Tests exist but require authentication/credentials to run
+  doCheck = false;
+
+  pythonImportsCheck = [ "britive" ];
+
+  meta = {
+    description = "A pure Python SDK for the Britive API";
+    homepage = "https://github.com/britive/python-sdk";
+    changelog = "https://github.com/britive/python-sdk/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matrixman ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c7ad84e3e90..d8259bb54560 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2114,6 +2114,8 @@ self: super: with self; {
 
   brian2 = callPackage ../development/python-modules/brian2 { };
 
+  britive = callPackage ../development/python-modules/britive { };
+
   bring-api = callPackage ../development/python-modules/bring-api { };
 
   broadbean = callPackage ../development/python-modules/broadbean { };
