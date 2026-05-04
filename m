From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.brainzutils: init at 3.0.0
Date: Mon, 04 May 2026 18:25:00 +0000
Message-ID: <516595.patch.a56d31d3ef27@nixpkgs.nixlore.dev>
In-Reply-To: <516595@nixpkgs.nixlore.dev>
References: <516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516595/commits/a56d31d3ef27050b91888492831f6aa5fc14529c
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/brainzutils/default.nix    | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/brainzutils/default.nix

diff --git a/pkgs/development/python-modules/brainzutils/default.nix b/pkgs/development/python-modules/brainzutils/default.nix
new file mode 100644
index 000000000000..24a8f29cdcb9
--- /dev/null
+++ b/pkgs/development/python-modules/brainzutils/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  click,
+  flask,
+  flask-debugtoolbar,
+  itsdangerous,
+  jinja2,
+  markupsafe,
+  mbdata,
+  msgpack,
+  redis,
+  requests,
+  sentry-sdk,
+  sqlalchemy,
+  werkzeug,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "brainzutils";
+  version = "3.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "metabrainz";
+    repo = "brainzutils-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NzBas9T+BxKTauSPSGsw6mOx8vjNEIeA7Rpf74efTro=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    click
+    flask
+    flask-debugtoolbar
+    itsdangerous
+    jinja2
+    markupsafe
+    mbdata
+    msgpack
+    redis
+    requests
+    sentry-sdk
+    sqlalchemy
+    werkzeug
+  ];
+
+  pythonImportsCheck = [ "brainzutils" ];
+
+  meta = {
+    description = "Python utilities shared across MetaBrainz projects";
+    homepage = "https://github.com/metabrainz/brainzutils-python";
+    changelog = "https://github.com/metabrainz/brainzutils-python/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
