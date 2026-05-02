From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] flask-debugtoolbar-sqlalchemy: init at 1.1.2
Date: Sat, 02 May 2026 16:41:33 +0000
Message-ID: <515907.patch.58e82715a62f@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/58e82715a62fcf7ba21c19edb7546a06d22aa90d
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-debugtoolbar-sqlalchemy/default.nix | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +-
 2 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix

diff --git a/pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix b/pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix
new file mode 100644
index 000000000000..f52cf0b1a35b
--- /dev/null
+++ b/pkgs/development/python-modules/flask-debugtoolbar-sqlalchemy/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromSourcehut,
+  setuptools,
+  flask-debugtoolbar,
+  sqlalchemy,
+  sqlparse,
+  pygments,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-debugtoolbar-sqlalchemy";
+  version = "0.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromSourcehut {
+    owner = "~ihabunek";
+    repo = "flask_debugtoolbar_sqlalchemy";
+    tag = finalAttrs.version;
+    hash = "sha256-Oxe2ircmVtd5IAibsK3mAVS1KM13coSNFzm0Xuft3VQ=";
+  };
+
+  postPatch = ''
+    sed -i "s/version = subprocess.*/version = '0.2.0'/g" setup.py
+    sed -i "/stdout=subprocess.PIPE/d" setup.py
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    flask-debugtoolbar
+    sqlalchemy
+    sqlparse
+    pygments
+  ];
+
+  pythonImportsCheck = [ "flask_debugtoolbar_sqlalchemy" ];
+
+  doCheck = false; # no tests directory
+
+  meta = {
+    description = "SQLAlchemy panel for the Flask Debug Toolbar";
+    longDescription = ''
+      Flask Debug Toolbar panel for SQLAlchemy. It adds a database tab to the debug toolbar.
+    '';
+    homepage = "https://git.sr.ht/~ihabunek/flask_debugtoolbar_sqlalchemy";
+    changelog = "https://git.sr.ht/~ihabunek/flask_debugtoolbar_sqlalchemy/tree/${finalAttrs.version}/item/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ffe8094d182c..9547339676fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6267,7 +6267,8 @@ self: super: with self; {
   flask-cors = callPackage ../development/python-modules/flask-cors { };
 
   flask-debugtoolbar = callPackage ../development/python-modules/flask-debugtoolbar { };
-  flask-dance = callPackage ../development/python-modules/flask-dance { };
+
+  flask-debugtoolbar-sqlalchemy = callPackage ../development/python-modules/flask-debugtoolbar-sqlalchemy { };  flask-dance = callPackage ../development/python-modules/flask-dance { };
 
   flask-dramatiq = callPackage ../development/python-modules/flask-dramatiq { };
 
