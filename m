From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/93] python3Packages.syrupy_6: init at 6.0.0
Date: Wed, 02 Sep 2026 20:39:20 +0000
Message-ID: <559280.patch.20a8e3a6be08@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/20a8e3a6be080bda6f4b271f60cb6e3f2b06dfc1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syrupy/6.nix | 53 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix           |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/syrupy/6.nix

diff --git a/pkgs/development/python-modules/syrupy/6.nix b/pkgs/development/python-modules/syrupy/6.nix
new file mode 100644
index 000000000000..11efd8b12cb3
--- /dev/null
+++ b/pkgs/development/python-modules/syrupy/6.nix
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
+  version = "6.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "syrupy-project";
+    repo = "syrupy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dpGEX0abz20sI+tVSRXQRbFTz/EOQEwbduOdtLZS/AQ=";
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
index b55259ee5e43..ca1d118c5b6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20212,6 +20212,8 @@ self: super: with self; {
 
   syrupy = callPackage ../development/python-modules/syrupy { };
 
+  syrupy_6 = callPackage ../development/python-modules/syrupy/6.nix { };
+
   syslog-rfc5424-formatter = callPackage ../development/python-modules/syslog-rfc5424-formatter { };
 
   sysrsync = callPackage ../development/python-modules/sysrsync { };
