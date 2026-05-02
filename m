From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] flask-profiler: init at 1.8.1
Date: Sat, 02 May 2026 16:41:34 +0000
Message-ID: <515907.patch.d11e78a661f5@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/d11e78a661f539f1a9b22c5db7dd8914d8025c05
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-profiler/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-profiler/default.nix

diff --git a/pkgs/development/python-modules/flask-profiler/default.nix b/pkgs/development/python-modules/flask-profiler/default.nix
new file mode 100644
index 000000000000..6a0ff4e43729
--- /dev/null
+++ b/pkgs/development/python-modules/flask-profiler/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  flask,
+  flask-httpauth,
+  simplejson,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-profiler";
+  version = "1.8";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "muatik";
+    repo = "flask-profiler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1am4OxzUTYdCkhT/Mm770ycTAIA9bZr65HgQ/SC1PMU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    flask
+    flask-httpauth
+    simplejson
+  ];
+
+  doCheck = false; # Tests require a running MongoDB or Redis instance
+
+  pythonImportsCheck = [ "flask_profiler" ];
+
+  meta = {
+    description = "Profiler and dashboard for Flask applications";
+    longDescription = ''
+      Flask-profiler measures the performance of Flask endpoints and displays
+      information like response times, success rates, and basic statistics via an API
+      and web interface.
+    '';
+    homepage = "https://github.com/muatik/flask-profiler";
+    changelog = "https://github.com/muatik/flask-profiler/blob/v${finalAttrs.version}/changelog.txt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9547339676fc..319c2b92a8b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6308,6 +6308,7 @@ self: super: with self; {
 
   flask-principal = callPackage ../development/python-modules/flask-principal { };
 
+  flask-profiler = callPackage ../development/python-modules/flask-profiler { };
   flask-pymongo = callPackage ../development/python-modules/flask-pymongo { };
 
   flask-restful = callPackage ../development/python-modules/flask-restful { };
