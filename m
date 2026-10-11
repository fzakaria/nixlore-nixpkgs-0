From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tls-client: 1.0.1 -> 2.0.0
Date: Sun, 11 Oct 2026 11:24:39 +0000
Message-ID: <572776.patch.f1eace32d297@nixpkgs.nixlore.dev>
In-Reply-To: <572776@nixpkgs.nixlore.dev>
References: <572776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572776/commits/f1eace32d297311646d368e94bf0dcf1e704054e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FlorianREGAZ/Python-Tls-Client/releases/tag/2.0.0
---
 .../python-modules/tls-client/default.nix     | 39 +++++++++++++------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/tls-client/default.nix b/pkgs/development/python-modules/tls-client/default.nix
index 453ff4aededf..f5d491669fcd 100644
--- a/pkgs/development/python-modules/tls-client/default.nix
+++ b/pkgs/development/python-modules/tls-client/default.nix
@@ -2,36 +2,53 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  fetchurl,
+  hatchling,
+  pytest-cov-stub,
+  pytest-httpbin,
+  pytestCheckHook,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+let
+  tlsClientLibrary = fetchurl {
+    url = "https://github.com/bogdanfinn/tls-client/releases/download/v1.16.0/tls-client-linux-ubuntu-amd64-1.16.0.so";
+    hash = "sha256-LshTSWY0VF56fqAocVdjlI1Vu92XrKfsqp/qjC67CN8=";
+  };
+in
+buildPythonPackage (finalAttrs: {
   pname = "tls-client";
-  version = "1.0.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FlorianREGAZ";
     repo = "Python-Tls-Client";
-    tag = version;
-    hash = "sha256-0eH9fA/oQzrgXcQilUdg4AaTqezj1Q9hP9olhZEDeBc=";
+    tag = finalAttrs.version;
+    hash = "sha256-P146wQ43dXaVOLkD9hat14XS6u9FWllsyrOeyXknD98=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    cp ${tlsClientLibrary} tls_client/dependencies/tls-client-linux-ubuntu-amd64.so
+  '';
+
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [ typing-extensions ];
+  dependencies = [ typing-extensions ];
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-httpbin
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "tls_client" ];
 
   meta = {
     description = "Advanced HTTP Library";
     homepage = "https://github.com/FlorianREGAZ/Python-Tls-Client";
-    changelog = "https://github.com/FlorianREGAZ/Python-Tls-Client/releases/tag/${version}";
+    changelog = "https://github.com/FlorianREGAZ/Python-Tls-Client/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
