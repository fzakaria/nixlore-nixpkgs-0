From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flask-ldap3-login: init at 1.0.2
Date: Thu, 28 May 2026 20:48:55 +0000
Message-ID: <525349.patch.f22ec572042e@nixpkgs.nixlore.dev>
In-Reply-To: <525349@nixpkgs.nixlore.dev>
References: <525349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525349/commits/f22ec572042e5c2116de9ed58aa63b6050b5fc48
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-ldap3-login/default.nix             | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-ldap3-login/default.nix

diff --git a/pkgs/development/python-modules/flask-ldap3-login/default.nix b/pkgs/development/python-modules/flask-ldap3-login/default.nix
new file mode 100644
index 000000000000..e321014da32a
--- /dev/null
+++ b/pkgs/development/python-modules/flask-ldap3-login/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  flask,
+  flask-wtf,
+  wtforms,
+  ldap3,
+  mock,
+}:
+
+buildPythonPackage rec {
+  pname = "flask-ldap3-login";
+  version = "1.0.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nickw444";
+    repo = "flask-ldap3-login";
+    tag = version;
+    hash = "sha256-bWu+hCVnNRSWvXgB2pAcCdhXJQEg3mZeAfZgxUqVOkY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    flask
+    flask-wtf
+    ldap3
+    wtforms
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+  ];
+
+  pythonImportsCheck = [ "flask_ldap3_login" ];
+
+  meta = {
+    description = "LDAP3 Logins for Flask/Flask-Login";
+    homepage = "https://flask-ldap3-login.readthedocs.org";
+    changelog = "https://github.com/nickw444/flask-ldap3-login/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0dd790052bc..ac9e7f1951ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5747,6 +5747,8 @@ self: super: with self; {
 
   flask-jwt-extended = callPackage ../development/python-modules/flask-jwt-extended { };
 
+  flask-ldap3-login = callPackage ../development/python-modules/flask-ldap3-login { };
+
   flask-limiter = callPackage ../development/python-modules/flask-limiter { };
 
   flask-login = callPackage ../development/python-modules/flask-login { };
