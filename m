From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flask-apscheduler: init at 1.13.1
Date: Thu, 28 May 2026 20:48:54 +0000
Message-ID: <525349.patch.25e22edb8d11@nixpkgs.nixlore.dev>
In-Reply-To: <525349@nixpkgs.nixlore.dev>
References: <525349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525349/commits/25e22edb8d11866d9acfcfbc4f9e8c28ba7fd526
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-apscheduler/default.nix             | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-apscheduler/default.nix

diff --git a/pkgs/development/python-modules/flask-apscheduler/default.nix b/pkgs/development/python-modules/flask-apscheduler/default.nix
new file mode 100644
index 000000000000..2a86c5c30881
--- /dev/null
+++ b/pkgs/development/python-modules/flask-apscheduler/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  flask,
+  apscheduler,
+  python-dateutil,
+  pytz,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-apscheduler";
+  version = "1.13.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "viniciuschiele";
+    repo = "flask-apscheduler";
+    tag = version;
+    hash = "sha256-0gZueUuBBpKGWE6OCJiJL/EEIMqCVc3hgLKwIWFuSZI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    flask
+    apscheduler
+    python-dateutil
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytz
+  ];
+
+  pythonImportsCheck = [ "flask_apscheduler" ];
+
+  meta = {
+    description = "APScheduler support for Flask";
+    homepage = "https://github.com/viniciuschiele/flask-apscheduler";
+    changelog = "https://github.com/viniciuschiele/flask-apscheduler/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a383a1dd9650..e0dd790052bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5717,6 +5717,8 @@ self: super: with self; {
 
   flask-appbuilder = callPackage ../development/python-modules/flask-appbuilder { };
 
+  flask-apscheduler = callPackage ../development/python-modules/flask-apscheduler { };
+
   flask-assets = callPackage ../development/python-modules/flask-assets { };
 
   flask-babel = callPackage ../development/python-modules/flask-babel { };
