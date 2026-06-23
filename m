From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.uwuipy: init at 1.0.0
Date: Tue, 23 Jun 2026 17:16:50 +0000
Message-ID: <534671.patch.0a211c3b115b@nixpkgs.nixlore.dev>
In-Reply-To: <534671@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671/commits/0a211c3b115b598436df7510c001b135fa16e905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uwuipy/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/uwuipy/default.nix

diff --git a/pkgs/development/python-modules/uwuipy/default.nix b/pkgs/development/python-modules/uwuipy/default.nix
new file mode 100644
index 000000000000..e739970ed3cb
--- /dev/null
+++ b/pkgs/development/python-modules/uwuipy/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "uwuipy";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Cuprum77";
+    repo = "uwuipy";
+    # https://github.com/Cuprum77/uwuipy/issues/14
+    rev = "faa2857cded0b7174c956b56d432f6e99f155d71";
+    hash = "sha256-IpiJFq1IF32klGXgEHy/4rYbInMGetPqZnsc8FVizkw=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "uwuipy" ];
+
+  meta = {
+    description = "Allows the easy implementation of uwuifying words for applications like Discord bots and websites";
+    homepage = "https://github.com/Cuprum77/uwuipy/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0222435d31fe..8c5958a292fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21205,6 +21205,8 @@ self: super: with self; {
 
   uwsgi-chunked = callPackage ../development/python-modules/uwsgi-chunked { };
 
+  uwuipy = callPackage ../development/python-modules/uwuipy { };
+
   uxsim = callPackage ../development/python-modules/uxsim { };
 
   vaa = callPackage ../development/python-modules/vaa { };
