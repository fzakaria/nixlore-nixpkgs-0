From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asgi-correlation-id: init at 5.0.1
Date: Sun, 30 Aug 2026 13:56:01 +0000
Message-ID: <558043.patch.e1497e7a3ada@nixpkgs.nixlore.dev>
In-Reply-To: <558043@nixpkgs.nixlore.dev>
References: <558043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558043/commits/e1497e7a3adaefc4ee8a391a9b34215f6cb22f13
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)

adding structuredAttrs and pythonImportsCheck
---
 .../asgi-correlation-id/default.nix           | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/asgi-correlation-id/default.nix

diff --git a/pkgs/development/python-modules/asgi-correlation-id/default.nix b/pkgs/development/python-modules/asgi-correlation-id/default.nix
new file mode 100644
index 000000000000..93a43dfb292e
--- /dev/null
+++ b/pkgs/development/python-modules/asgi-correlation-id/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  starlette,
+  sentry-sdk,
+  pytestCheckHook,
+  pytest-mock,
+  pytest-asyncio,
+  fastapi,
+  httpx,
+  requests,
+  websockets,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "asgi-correlation-id";
+  version = "5.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "snok";
+    repo = "asgi-correlation-id";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KLoc+MGgw+gcN5UfGXt2UMTK488voCsqxlhtVBG+kjM=";
+  };
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.7.2,<0.8' 'uv_build'
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ starlette ];
+
+  optional-dependencies = {
+    sentry = [ sentry-sdk ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    pytest-asyncio
+    fastapi
+    httpx
+    requests
+    websockets
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.sentry;
+
+  pythonImportsCheck = [ "asgi_correlation_id" ];
+  meta = {
+    description = "Middleware correlating project logs to individual requests";
+    homepage = "https://github.com/snok/asgi-correlation-id";
+    changelog = "https://github.com/snok/asgi-correlation-id/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..0fb505c8e6dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1387,6 +1387,8 @@ self: super: with self; {
 
   asf-search = callPackage ../development/python-modules/asf-search { };
 
+  asgi-correlation-id = callPackage ../development/python-modules/asgi-correlation-id { };
+
   asgi-csrf = callPackage ../development/python-modules/asgi-csrf { };
 
   asgi-lifespan = callPackage ../development/python-modules/asgi-lifespan { };
