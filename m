From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.logboth: init at 0.1.0
Date: Mon, 08 Dec 2025 05:59:12 +0000
Message-ID: <468884.patch.3dba6e97d9e5@nixpkgs.nixlore.dev>
In-Reply-To: <468884@nixpkgs.nixlore.dev>
References: <468884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468884/commits/3dba6e97d9e586f563d7a7c63e1d0358b6070248
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logboth/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/logboth/default.nix

diff --git a/pkgs/development/python-modules/logboth/default.nix b/pkgs/development/python-modules/logboth/default.nix
new file mode 100644
index 000000000000..6e4ced1405ef
--- /dev/null
+++ b/pkgs/development/python-modules/logboth/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "logboth";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "zehkira";
+    repo = "logboth";
+    tag = "v${version}";
+    hash = "sha256-z62atvFYrRqjcGQbTlWadoG1TPrNl8WwDBclzhqQtPA=";
+  };
+
+  build-system = [ setuptools ];
+
+  checkPhase = ''
+    runHook preInstallCheck
+
+    python3 source/tests/tests.py
+
+    runHook postInstallCheck
+  '';
+
+  pythonImportsCheck = [ "logboth" ];
+
+  meta = {
+    description = "Easily write logs to standard output and a file at the same time";
+    homepage = "https://gitlab.com/zehkira/logboth";
+    license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1088b0f44464..5bf62c2025f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8976,6 +8976,8 @@ self: super: with self; {
 
   logbook = callPackage ../development/python-modules/logbook { };
 
+  logboth = callPackage ../development/python-modules/logboth { };
+
   logfury = callPackage ../development/python-modules/logfury { };
 
   logging-journald = callPackage ../development/python-modules/logging-journald { };
