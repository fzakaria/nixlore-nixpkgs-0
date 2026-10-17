From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.syrupy_5: init at 5.5.3
Date: Sat, 17 Oct 2026 03:58:39 +0000
Message-ID: <575117.patch.ae7b6b6e71c0@nixpkgs.nixlore.dev>
In-Reply-To: <575117@nixpkgs.nixlore.dev>
References: <575117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575117/commits/ae7b6b6e71c0098622e14c7a7dfa26901abe8684
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syrupy/5.nix | 53 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix           |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/syrupy/5.nix

diff --git a/pkgs/development/python-modules/syrupy/5.nix b/pkgs/development/python-modules/syrupy/5.nix
new file mode 100644
index 000000000000..08a2e69b4708
--- /dev/null
+++ b/pkgs/development/python-modules/syrupy/5.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hypothesis,
+  pydantic,
+  pytest,
+  pytest-xdist,
+  invoke,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "syrupy";
+  version = "5.5.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "syrupy-project";
+    repo = "syrupy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aFwYJsDviI7j7xeEdtDGy0t4JCLMr/z57Gjl9mQo0SE=";
+  };
+
+  build-system = [ hatchling ];
+
+  buildInputs = [ pytest ];
+
+  nativeCheckInputs = [
+    hypothesis
+    invoke
+    pydantic
+    pytest
+    pytest-xdist
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    # https://github.com/tophat/syrupy/blob/main/CONTRIBUTING.md#local-development
+    invoke test
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "syrupy" ];
+
+  meta = {
+    changelog = "https://github.com/syrupy-project/syrupy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Pytest Snapshot Test Utility";
+    homepage = "https://github.com/syrupy-project/syrupy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a47c97eed0c..0e9bf9956516 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20418,6 +20418,8 @@ self: super: with self; {
 
   syrupy = callPackage ../development/python-modules/syrupy { };
 
+  syrupy_5 = callPackage ../development/python-modules/syrupy/5.nix { };
+
   syslog-rfc5424-formatter = callPackage ../development/python-modules/syslog-rfc5424-formatter { };
 
   sysrsync = callPackage ../development/python-modules/sysrsync { };
