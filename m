From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.doipclient: init at 1.1.8
Date: Fri, 20 Feb 2026 12:48:15 +0000
Message-ID: <492450.patch.e5d3647ede76@nixpkgs.nixlore.dev>
In-Reply-To: <492450@nixpkgs.nixlore.dev>
References: <492450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492450/commits/e5d3647ede7669ed9e2de495f85027ae35cdae5c
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doipclient/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/doipclient/default.nix

diff --git a/pkgs/development/python-modules/doipclient/default.nix b/pkgs/development/python-modules/doipclient/default.nix
new file mode 100644
index 000000000000..8b3fdde3837f
--- /dev/null
+++ b/pkgs/development/python-modules/doipclient/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  udsoncan,
+  pytestCheckHook,
+  pytest-mock,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "doipclient";
+  version = "1.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jacobschaer";
+    repo = "python-doipclient";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Hufp5nKuvURKVFwc0H94PrWg04m6zF+y8gZS0HqQ94g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    udsoncan
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  pythonImportsCheck = [ "doipclient" ];
+
+  meta = {
+    description = "Enables Diagnostic over IP communication with automotive ECUs";
+    homepage = "https://github.com/jacobschaer/python-doipclient";
+    changelog = "https://github.com/jacobschaer/python-doipclient/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mana-byte
+      RossSmyth
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee088d7fca86..0fcbfbe8e13f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4528,6 +4528,8 @@ self: super: with self; {
 
   dohq-artifactory = callPackage ../development/python-modules/dohq-artifactory { };
 
+  doipclient = callPackage ../development/python-modules/doipclient { };
+
   doit = callPackage ../development/python-modules/doit { };
 
   doit-py = callPackage ../development/python-modules/doit-py { };
