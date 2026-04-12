From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.httpx-curl-cffi: init at 0.1.5
Date: Sun, 12 Apr 2026 14:13:32 +0000
Message-ID: <509274.patch.d2ee58813770@nixpkgs.nixlore.dev>
In-Reply-To: <509274@nixpkgs.nixlore.dev>
References: <509274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509274/commits/d2ee588137705c5fa05e262c7dfb9549f1ab1862
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../httpx-curl-cffi/default.nix               | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpx-curl-cffi/default.nix

diff --git a/pkgs/development/python-modules/httpx-curl-cffi/default.nix b/pkgs/development/python-modules/httpx-curl-cffi/default.nix
new file mode 100644
index 000000000000..8420f97e8c99
--- /dev/null
+++ b/pkgs/development/python-modules/httpx-curl-cffi/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pdm-backend,
+  curl-cffi,
+  httpx,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "httpx-curl-cffi";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "httpx_curl_cffi";
+    inherit (finalAttrs) version;
+    hash = "sha256-F37plo6doUJAcBeBbMP7CKsoGxNPdzqTWbakZQpsgfM=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    curl-cffi
+    httpx
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "httpx_curl_cffi"
+  ];
+
+  meta = {
+    description = "Httpx transport for curl_cffi (python bindings for curl-impersonate";
+    homepage = "https://pypi.org/project/httpx-curl-cffi";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ xanderio ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91208e3b4e53..770c5f723711 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7224,6 +7224,8 @@ self: super: with self; {
 
   httpx-auth = callPackage ../development/python-modules/httpx-auth { };
 
+  httpx-curl-cffi = callPackage ../development/python-modules/httpx-curl-cffi { };
+
   httpx-ntlm = callPackage ../development/python-modules/httpx-ntlm { };
 
   httpx-oauth = callPackage ../development/python-modules/httpx-oauth { };
