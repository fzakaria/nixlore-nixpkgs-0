From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohttp-asgi-connector: init at 1.1.2
Date: Fri, 06 Mar 2026 23:23:32 +0000
Message-ID: <497395.patch.b41cf4b1d89c@nixpkgs.nixlore.dev>
In-Reply-To: <497395@nixpkgs.nixlore.dev>
References: <497395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497395/commits/b41cf4b1d89cd5341b9d52a017a5862fba377a8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An AIOHTTP ClientSession connector for directly interacting
with ASGI applications

https://github.com/thearchitector/aiohttp-asgi-connector
---
 .../aiohttp-asgi-connector/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohttp-asgi-connector/default.nix

diff --git a/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix b/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
new file mode 100644
index 000000000000..e5e23d75d69d
--- /dev/null
+++ b/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fastapi,
+  fetchFromGitHub,
+  pdm-backend,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-multipart,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiohttp-asgi-connector";
+  version = "1.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thearchitector";
+    repo = "aiohttp-asgi-connector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kvHsn8avq0Fi4ceg3ispFoQp0HJKzBv4tgley7XWMrY=";
+  };
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    fastapi
+    pytest-asyncio
+    pytestCheckHook
+    python-multipart
+  ];
+
+  pythonImportsCheck = [ "aiohttp_asgi_connector" ];
+
+  meta = {
+    description = "An AIOHTTP ClientSession connector for directly interacting with ASGI applications";
+    homepage = "https://github.com/thearchitector/aiohttp-asgi-connector";
+    changelog = "https://github.com/thearchitector/aiohttp-asgi-connector/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07f3805cb669..f3df14ac530c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -318,6 +318,8 @@ self: super: with self; {
 
   aiohttp-apispec = callPackage ../development/python-modules/aiohttp-apispec { };
 
+  aiohttp-asgi-connector = callPackage ../development/python-modules/aiohttp-asgi-connector { };
+
   aiohttp-asyncmdnsresolver = callPackage ../development/python-modules/aiohttp-asyncmdnsresolver { };
 
   aiohttp-basicauth = callPackage ../development/python-modules/aiohttp-basicauth { };
