From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.flightradarapi: init at 1.6.3
Date: Sat, 10 Oct 2026 21:41:24 +0000
Message-ID: <572609.patch.29b30e33e57c@nixpkgs.nixlore.dev>
In-Reply-To: <572609@nixpkgs.nixlore.dev>
References: <572609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572609/commits/29b30e33e57cef3862d4c963ab3a53aeb98df5f6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flightradarapi/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/flightradarapi/default.nix

diff --git a/pkgs/development/python-modules/flightradarapi/default.nix b/pkgs/development/python-modules/flightradarapi/default.nix
new file mode 100644
index 000000000000..0aabacd93feb
--- /dev/null
+++ b/pkgs/development/python-modules/flightradarapi/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  beautifulsoup4,
+  brotli,
+  buildPythonPackage,
+  curl-cffi,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flightradarapi";
+  version = "1.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JeanExtreme002";
+    repo = "FlightRadarAPI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u3Ow30B8aUaYe+9wHzm3lV3esc4eE2FHarC72SLxYro=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    beautifulsoup4
+    brotli
+    curl-cffi
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestMarks = [ "integration" ];
+
+  pythonImportsCheck = [ "FlightRadarAPI" ];
+
+  meta = {
+    description = "Unofficial Python SDK for FlightRadar24";
+    homepage = "https://github.com/JeanExtreme002/FlightRadarAPI";
+    changelog = "https://github.com/JeanExtreme002/FlightRadarAPI/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bab3400bde4..97135456a96b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6381,6 +6381,8 @@ self: super: with self; {
 
   flickrapi = callPackage ../development/python-modules/flickrapi { };
 
+  flightradarapi = callPackage ../development/python-modules/flightradarapi { };
+
   flipr-api = callPackage ../development/python-modules/flipr-api { };
 
   flit = callPackage ../development/python-modules/flit { };
