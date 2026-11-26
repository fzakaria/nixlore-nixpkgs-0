From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meteoalarmapi: init at 0.5.0
Date: Thu, 26 Nov 2026 19:45:54 +0000
Message-ID: <593789.patch.c4f7dcb3f923@nixpkgs.nixlore.dev>
In-Reply-To: <593789@nixpkgs.nixlore.dev>
References: <593789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593789/commits/c4f7dcb3f9231b2d4a7eb3479d6defe33c34c562
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meteoalarmapi/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/meteoalarmapi/default.nix

diff --git a/pkgs/development/python-modules/meteoalarmapi/default.nix b/pkgs/development/python-modules/meteoalarmapi/default.nix
new file mode 100644
index 000000000000..b215e2f34785
--- /dev/null
+++ b/pkgs/development/python-modules/meteoalarmapi/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  requests,
+  requests-mock,
+  xmltodict,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "meteoalarmapi";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mastermc0";
+    repo = "meteoalarmapi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5GZ5XHZmLcE7y6B2VCPeQDU8JbJl5O8DfYs92mtUtcU=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+    xmltodict
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  disabledTests = [
+    # Attempts a real DNS lookup to simulate a connection failure.
+    "test_server_not_reachable"
+    # Expects a 404 response from the live MeteoAlarm feed.
+    "test_wrong_country_name"
+  ];
+
+  pythonImportsCheck = [ "meteoalarmapi" ];
+
+  meta = {
+    description = "Python library for European weather alerts from MeteoAlarm.org";
+    homepage = "https://github.com/mastermc0/meteoalarmapi";
+    changelog = "https://github.com/mastermc0/meteoalarmapi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..3800d922422c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10972,6 +10972,8 @@ self: super: with self; {
 
   meteo-lt-pkg = callPackage ../development/python-modules/meteo-lt-pkg { };
 
+  meteoalarmapi = callPackage ../development/python-modules/meteoalarmapi { };
+
   meteoalertapi = callPackage ../development/python-modules/meteoalertapi { };
 
   meteocalc = callPackage ../development/python-modules/meteocalc { };
