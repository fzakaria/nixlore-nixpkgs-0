From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.pytest-scim2-server: 0.1.6 -> 0.3.0
Date: Sat, 31 Oct 2026 18:52:20 +0000
Message-ID: <581494.patch.d36a78b34b97@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/d36a78b34b97352bf97a1b7685622696d4746192
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-scim2-server/default.nix           | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-scim2-server/default.nix b/pkgs/development/python-modules/pytest-scim2-server/default.nix
index 08a45f80ab2f..73ab9b8f5601 100644
--- a/pkgs/development/python-modules/pytest-scim2-server/default.nix
+++ b/pkgs/development/python-modules/pytest-scim2-server/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  hatchling,
+  fetchFromGitHub,
+  uv-build,
   portpicker,
   pytest,
   scim2-server,
@@ -11,20 +11,26 @@
   cacert,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-scim2-server";
-  version = "0.1.6";
+  version = "0.3.0";
 
   pyproject = true;
 
   # Pypi doesn't link a VCS repository
-  src = fetchPypi {
-    pname = "pytest_scim2_server";
-    inherit version;
-    hash = "sha256-Diu8TPPELQG30NZvafI/t7IR+HzkI0sPsjcUFxwVPLw=";
+  src = fetchFromGitHub {
+    owner = "pytest-dev";
+    repo = "pytest-scim2-server";
+    tag = finalAttrs.version;
+    hash = "sha256-GKIFGuqPeTI6tMo5o08i/twkke95A9YVcNkcymRgGK8=";
   };
 
-  build-system = [ hatchling ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.12.13,<0.13.0' 'uv_build'
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [
     portpicker
@@ -36,15 +42,16 @@ buildPythonPackage rec {
     pytestCheckHook
     scim2-client
   ]
-  ++ scim2-client.optional-dependencies.httpx;
+  ++ scim2-client.optional-dependencies.httpx2;
 
   env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
   pythonImportsCheck = [ "pytest_scim2_server" ];
 
   meta = {
-    homepage = "https://pypi.org/project/pytest-scim2-server";
+    homepage = "https://github.com/pytest-dev/pytest-scim2-server";
+    changelog = "https://github.com/pytest-dev/pytest-scim2-server/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ erictapen ];
   };
-}
+})
