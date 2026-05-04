From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.flask-htmx: init at 0.4.0
Date: Mon, 04 May 2026 18:25:03 +0000
Message-ID: <516595.patch.9013ba1a3a2a@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/9013ba1a3a2a70d3519d72576b27aaaed37c9498
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-htmx/default.nix     | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-htmx/default.nix

diff --git a/pkgs/development/python-modules/flask-htmx/default.nix b/pkgs/development/python-modules/flask-htmx/default.nix
new file mode 100644
index 000000000000..966af464d808
--- /dev/null
+++ b/pkgs/development/python-modules/flask-htmx/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  flask,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-htmx";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "edmondchuc";
+    repo = "flask-htmx";
+    tag = finalAttrs.version;
+    hash = "sha256-MGcU/SDoOtteN/et7vdwE2oogm/mRJAcAGn6tYqj9OY=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ flask ];
+
+  pythonImportsCheck = [ "flask_htmx" ];
+
+  meta = {
+    description = "Flask extension for working with HTMX";
+    homepage = "https://github.com/edmondchuc/flask-htmx";
+    changelog = "https://github.com/edmondchuc/flask-htmx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
