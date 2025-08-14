From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mopidyapi: init at 1.1.0
Date: Thu, 14 Aug 2025 14:24:47 +0000
Message-ID: <433691.patch.0d12a403da64@nixpkgs.nixlore.dev>
In-Reply-To: <433691@nixpkgs.nixlore.dev>
References: <433691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433691/commits/0d12a403da64c42f82e7b13182e50bf11df36136
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for interacting with Mopidy via its JSON RPC API

https://github.com/AsbjornOlling/mopidyapi
---
 .../python-modules/mopidyapi/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/mopidyapi/default.nix

diff --git a/pkgs/development/python-modules/mopidyapi/default.nix b/pkgs/development/python-modules/mopidyapi/default.nix
new file mode 100644
index 000000000000..aacd9fcf7adc
--- /dev/null
+++ b/pkgs/development/python-modules/mopidyapi/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  flit-core,
+  requests,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidyapi";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-n1BJGHFZvuGSSumEXWIjH/CiHs5w/8skhz7yfR7Jplw=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"flit"' '"flit_core"' \
+      --replace-fail "flit.buildapi" "flit_core.buildapi"
+  '';
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    requests
+    websockets
+  ];
+
+  pythonImportsCheck = [ "mopidyapi" ];
+
+  # PyPi does not include tests
+  doCheck = false;
+
+  meta = {
+    description = "Module for interacting with Mopidy via its JSON RPC API";
+    homepage = "https://github.com/AsbjornOlling/mopidyapi";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f07217d973d..ac82de55eee1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9526,6 +9526,8 @@ self: super: with self; {
 
   mopeka-iot-ble = callPackage ../development/python-modules/mopeka-iot-ble { };
 
+  mopidyapi = callPackage ../development/python-modules/mopidyapi { };
+
   more-itertools = callPackage ../development/python-modules/more-itertools { };
 
   more-properties = callPackage ../development/python-modules/more-properties { };
