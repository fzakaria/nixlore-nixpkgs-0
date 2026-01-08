From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] python3Packages.django-error-report-2: init at 0.4.2
Date: Thu, 08 Jan 2026 09:39:43 +0000
Message-ID: <478011.patch.a7cb14f4caf0@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011/commits/a7cb14f4caf0d77147c4a294fd77de6b9c1a5532
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-error-report-2/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-error-report-2/default.nix

diff --git a/pkgs/development/python-modules/django-error-report-2/default.nix b/pkgs/development/python-modules/django-error-report-2/default.nix
new file mode 100644
index 000000000000..be1803e3a798
--- /dev/null
+++ b/pkgs/development/python-modules/django-error-report-2/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  pythonOlder,
+}:
+buildPythonPackage rec {
+  pname = "django-error-report-2";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "matmair";
+    repo = "django-error-report-2";
+    tag = version;
+    hash = "sha256-ZCaslqgruJxM8345/jSlZGruM+27H9hvwL0wtPkUzc0=";
+  };
+
+  disabled = pythonOlder "3.6";
+
+  dependencies = [
+    django
+  ];
+
+  build-system = [ setuptools ];
+  # There is no tests on upstream
+  doCheck = false;
+  pythonImportsCheck = [ "error_report" ];
+
+  meta = with lib; {
+    description = "Log/View Django server errors.";
+    homepage = "https://github.com/matmair/django-error-report-2";
+    changelog = "https://github.com/matmair/django-error-report-2/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kurogeek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e3349df144c..6dd6fd87045b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4164,6 +4164,8 @@ self: super: with self; {
 
   django-environ = callPackage ../development/python-modules/django-environ { };
 
+  django-error-report-2 = callPackage ../development/python-modules/django-error-report-2 { };
+
   django-extensions = callPackage ../development/python-modules/django-extensions { };
 
   django-filer = callPackage ../development/python-modules/django-filer { };
