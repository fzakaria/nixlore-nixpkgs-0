From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.flask-debugtoolbar: init at 0.16.0
Date: Mon, 04 May 2026 18:25:02 +0000
Message-ID: <516595.patch.97163d8d50d3@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/97163d8d50d3fbcb49edbc760f63e28b93247d2e
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flask-debugtoolbar/default.nix            | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/flask-debugtoolbar/default.nix

diff --git a/pkgs/development/python-modules/flask-debugtoolbar/default.nix b/pkgs/development/python-modules/flask-debugtoolbar/default.nix
new file mode 100644
index 000000000000..212fb7ea9edf
--- /dev/null
+++ b/pkgs/development/python-modules/flask-debugtoolbar/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  flask,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flask-debugtoolbar";
+  version = "0.16.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pallets-eco";
+    repo = "flask-debugtoolbar";
+    tag = finalAttrs.version;
+    hash = "sha256-qpVRMZPPegCsj9Rmo3tfNMlJAmPnaVTzGbqn1R0h3a4=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [ flask ];
+
+  pythonImportsCheck = [ "flask_debugtoolbar" ];
+
+  meta = {
+    description = "Toolbar overlay for debugging Flask applications";
+    homepage = "https://github.com/pallets-eco/flask-debugtoolbar";
+    changelog = "https://github.com/pallets-eco/flask-debugtoolbar/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
