From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] starlette-csrf: init at 3.0.0
Date: Fri, 01 May 2026 22:23:39 +0000
Message-ID: <515641.patch.7b621a35fc25@nixpkgs.nixlore.dev>
In-Reply-To: <515641@nixpkgs.nixlore.dev>
References: <515641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515641/commits/7b621a35fc254113476abea5f5d516c4480f52d9
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/starlette-csrf/default.nix | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/starlette-csrf/default.nix

diff --git a/pkgs/development/python-modules/starlette-csrf/default.nix b/pkgs/development/python-modules/starlette-csrf/default.nix
new file mode 100644
index 000000000000..64014449baf9
--- /dev/null
+++ b/pkgs/development/python-modules/starlette-csrf/default.nix
@@ -0,0 +1,61 @@
+{
+  asgi-lifespan,
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  hatch-regex-commit,
+  httpx,
+  itsdangerous,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  starlette,
+}:
+
+buildPythonPackage rec {
+  pname = "starlette-csrf";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "starlette_csrf";
+    inherit version;
+    hash = "sha256-evrKjHLMPHJuWUJ3ivU0VGB8o+ZT/YbNde412M0c+nc=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-regex-commit
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/test_middleware.py \
+      --replace-fail \
+        'httpx.AsyncClient(app=app, base_url="http://app.io")' \
+        'httpx.AsyncClient(transport=httpx.ASGITransport(app=app), base_url="http://app.io")'
+  '';
+
+  dependencies = [
+    itsdangerous
+    starlette
+  ];
+
+  nativeCheckInputs = [
+    asgi-lifespan
+    httpx
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "starlette_csrf" ];
+
+  meta = {
+    description = "Starlette middleware implementing Double Submit Cookie CSRF protection";
+    homepage = "https://github.com/frankie567/starlette-csrf";
+    changelog = "https://github.com/frankie567/starlette-csrf/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccf618720422..92400dc9eec3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20059,6 +20059,8 @@ self: super: with self; {
 
   starlette-context = callPackage ../development/python-modules/starlette-context { };
 
+  starlette-csrf = callPackage ../development/python-modules/starlette-csrf { };
+
   starlette-wtf = callPackage ../development/python-modules/starlette-wtf { };
 
   starline = callPackage ../development/python-modules/starline { };
