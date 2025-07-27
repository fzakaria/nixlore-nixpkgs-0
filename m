From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.otr: init at 2.1.0
Date: Sun, 27 Jul 2025 18:11:19 +0000
Message-ID: <428899.patch.e8f1900e2a62@nixpkgs.nixlore.dev>
In-Reply-To: <428899@nixpkgs.nixlore.dev>
References: <428899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428899/commits/e8f1900e2a62079abbb86145716a9828b9cdafed
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/otr/default.nix            | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/otr/default.nix

diff --git a/pkgs/development/python-modules/otr/default.nix b/pkgs/development/python-modules/otr/default.nix
new file mode 100644
index 000000000000..38e1927c129b
--- /dev/null
+++ b/pkgs/development/python-modules/otr/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  gmpy2,
+  python3-application,
+}:
+
+buildPythonPackage rec {
+  pname = "otr";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-otr";
+    tag = version;
+    hash = "sha256-jCyPEdWDEW1x0Id//yM67SvKvYpdyIfPmcCWiRgwvb0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    gmpy2
+    python3-application
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python3 test.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "otr" ];
+
+  meta = {
+    description = "Off-The-Record Messaging protocol implementation for Python";
+    homepage = "https://github.com/AGProjects/python3-otr";
+    license = lib.licenses.lgpl21Plus;
+    teams = [
+      lib.teams.ngi
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c85cb1d2f56b..bcb63858c9a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11081,6 +11081,8 @@ self: super: with self; {
 
   otpauth = callPackage ../development/python-modules/otpauth { };
 
+  otr = callPackage ../development/python-modules/otr { };
+
   ots-python = callPackage ../development/python-modules/ots-python { };
 
   ourgroceries = callPackage ../development/python-modules/ourgroceries { };
