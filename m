From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.httpxthrottlecache: init at 0.7.0
Date: Wed, 04 Nov 2026 00:01:48 +0000
Message-ID: <582900.patch.d14b31ed9f72@nixpkgs.nixlore.dev>
In-Reply-To: <582900@nixpkgs.nixlore.dev>
References: <582900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582900/commits/d14b31ed9f72ef0426e02b35a6264a9ebaad7baa
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../httpxthrottlecache/default.nix            | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpxthrottlecache/default.nix

diff --git a/pkgs/development/python-modules/httpxthrottlecache/default.nix b/pkgs/development/python-modules/httpxthrottlecache/default.nix
new file mode 100644
index 000000000000..bd00b88f9185
--- /dev/null
+++ b/pkgs/development/python-modules/httpxthrottlecache/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  aiofiles,
+  buildPythonPackage,
+  fetchFromGitHub,
+  filelock,
+  hatchling,
+  httpx,
+  httpx2,
+  primp,
+  pyrate-limiter,
+  uv-dynamic-versioning,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "httpxthrottlecache";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "paultiq";
+    repo = "httpxthrottlecache";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UTio/RU/r8pAhtogIKvOunC554BHmQ6UfhQ0OaELmqM=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    aiofiles
+    filelock
+    pyrate-limiter
+  ];
+
+  optional-dependencies = {
+    httpx = [ httpx ];
+    httpx2 = [ httpx2 ];
+    primp = [ primp ];
+  };
+
+  # Provides the optional HTTP client that `pythonImportsCheck` imports. The
+  # upstream test suite is not run: it talks to SEC EDGAR and requires
+  # EDGAR_IDENTITY to be set.
+  nativeCheckInputs = [ httpx ];
+
+  pythonImportsCheck = [ "httpxthrottlecache" ];
+
+  meta = {
+    description = "Caching and rate limiting HTTP client for httpx";
+    homepage = "https://github.com/paultiq/httpxthrottlecache";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7be755c05e25..b6acbbac9a56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7961,6 +7961,8 @@ self: super: with self; {
 
   httpx2-pytest = callPackage ../development/python-modules/httpx2-pytest { };
 
+  httpxthrottlecache = callPackage ../development/python-modules/httpxthrottlecache { };
+
   huawei-lte-api = callPackage ../development/python-modules/huawei-lte-api { };
 
   inherit (callPackage ../development/python-modules/huaweicloudsdk { })
