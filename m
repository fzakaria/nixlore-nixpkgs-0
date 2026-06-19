From: "mert-kurttutan" <kurttutan.mert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-static-digest: init at 0.4.1
Date: Fri, 19 Jun 2026 22:00:59 +0000
Message-ID: <533446.patch.60b3b829befc@nixpkgs.nixlore.dev>
In-Reply-To: <533446@nixpkgs.nixlore.dev>
References: <533446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533446/commits/60b3b829befc8ee348d1bbe7feab3da17de0b02d
X-GitHub-Login: mert-kurttutan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-static-digest/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-static-digest/default.nix

diff --git a/pkgs/development/python-modules/flask-static-digest/default.nix b/pkgs/development/python-modules/flask-static-digest/default.nix
new file mode 100644
index 000000000000..e22833682455
--- /dev/null
+++ b/pkgs/development/python-modules/flask-static-digest/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  flask,
+
+  # optional-dependencies
+  brotli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-static-digest";
+  version = "0.4.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nickjj";
+    repo = "flask-static-digest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A+NELUCjYTkUYbL0TIPvgGcJ49YRgoBn/eJRxi/yLyc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [ flask ];
+
+  optional-dependencies.brotli = [ brotli ];
+
+  # Upstream does not provide tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "flask_static_digest" ];
+
+  meta = {
+    description = "Flask extension for md5 tagging and compressing static files";
+    homepage = "https://github.com/nickjj/flask-static-digest";
+    changelog = "https://github.com/nickjj/flask-static-digest/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mert-kurttutan ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe310669b717..5235fe44f8d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5916,6 +5916,8 @@ self: super: with self; {
 
   flask-sslify = callPackage ../development/python-modules/flask-sslify { };
 
+  flask-static-digest = callPackage ../development/python-modules/flask-static-digest { };
+
   flask-swagger = callPackage ../development/python-modules/flask-swagger { };
 
   flask-swagger-ui = callPackage ../development/python-modules/flask-swagger-ui { };
