From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-health-api: init at 0.8.0
Date: Mon, 10 Aug 2026 21:52:01 +0000
Message-ID: <551290.patch.a3f698cc5856@nixpkgs.nixlore.dev>
In-Reply-To: <551290@nixpkgs.nixlore.dev>
References: <551290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551290/commits/a3f698cc585638094f07bab9c18059fc34d70824
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-health-api/default.nix             | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-health-api/default.nix

diff --git a/pkgs/development/python-modules/google-health-api/default.nix b/pkgs/development/python-modules/google-health-api/default.nix
new file mode 100644
index 000000000000..043d5081e6cd
--- /dev/null
+++ b/pkgs/development/python-modules/google-health-api/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  google-auth,
+  google-auth-oauthlib,
+  mashumaro,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "google-health-api";
+  version = "0.8.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "allenporter";
+    repo = "python-google-health-api";
+    tag = finalAttrs.version;
+    hash = "sha256-EyHQ2pNjz1GjwxgogyYCnr+oyloqJe6Qa2KhonW4xwY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    google-auth
+    google-auth-oauthlib
+    mashumaro
+    requests
+  ];
+
+  optional-dependencies.webhook = [ cryptography ];
+
+  nativeCheckInputs = [
+    cryptography
+    pytest-aiohttp
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "google_health_api" ];
+
+  meta = {
+    description = "Asynchronous, type-safe Python client library for the Google Health API";
+    homepage = "https://github.com/allenporter/python-google-health-api";
+    changelog = "https://github.com/allenporter/python-google-health-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9cb0c73e428..772dd3a8a21e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7072,6 +7072,8 @@ self: super: with self; {
 
   google-geo-type = callPackage ../development/python-modules/google-geo-type { };
 
+  google-health-api = callPackage ../development/python-modules/google-health-api { };
+
   google-i18n-address = callPackage ../development/python-modules/google-i18n-address { };
 
   google-maps-routing = callPackage ../development/python-modules/google-maps-routing { };
