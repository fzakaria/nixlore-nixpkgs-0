From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bandcamp-async-api: init at 0.2.2
Date: Thu, 09 Jul 2026 19:13:34 +0000
Message-ID: <540088.patch.ba5d1c384d8c@nixpkgs.nixlore.dev>
In-Reply-To: <540088@nixpkgs.nixlore.dev>
References: <540088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540088/commits/ba5d1c384d8caba6600e1b385b9bbfdcc2b16d4d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bandcamp-async-api/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/bandcamp-async-api/default.nix

diff --git a/pkgs/development/python-modules/bandcamp-async-api/default.nix b/pkgs/development/python-modules/bandcamp-async-api/default.nix
new file mode 100644
index 000000000000..c3cc1b22eb26
--- /dev/null
+++ b/pkgs/development/python-modules/bandcamp-async-api/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  python-dotenv,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bandcamp-async-api";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ALERTua";
+    repo = "bandcamp_async_api";
+    tag = finalAttrs.version;
+    hash = "sha256-pL1V3xAcI48cgddf0tmE+djGI7sagGAI3w0Qu7/O8pI=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "bandcamp_async_api" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    python-dotenv
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Modern, asynchronous Python client for the Bandcamp API";
+    homepage = "https://github.com/ALERTua/bandcamp_async_api";
+    # https://github.com/ALERTua/bandcamp_async_api/issues/34
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5108c480dd04..9ff1c407698f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2155,6 +2155,8 @@ self: super: with self; {
 
   bandcamp-api = callPackage ../development/python-modules/bandcamp-api { };
 
+  bandcamp-async-api = callPackage ../development/python-modules/bandcamp-async-api { };
+
   bandit = callPackage ../development/python-modules/bandit { };
 
   bangla = callPackage ../development/python-modules/bangla { };
