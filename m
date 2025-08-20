From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.microBeesPy: init at 0.3.5
Date: Wed, 20 Aug 2025 04:55:35 +0000
Message-ID: <435172.patch.1cb5f33ae6f8@nixpkgs.nixlore.dev>
In-Reply-To: <435172@nixpkgs.nixlore.dev>
References: <435172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435172/commits/1cb5f33ae6f818a410a14412038d165ec7443b1d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/microbeespy/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/microbeespy/default.nix

diff --git a/pkgs/development/python-modules/microbeespy/default.nix b/pkgs/development/python-modules/microbeespy/default.nix
new file mode 100644
index 000000000000..5bf477d7ab24
--- /dev/null
+++ b/pkgs/development/python-modules/microbeespy/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiohttp,
+  paho-mqtt,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "microbeespy";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microBeesTech";
+    repo = "pythonSDK";
+    tag = version;
+    hash = "sha256-h3IbWdZ/iHsNlAr/DfASj4dKNkQ4t1mUUeUIs00L8iU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    paho-mqtt
+  ];
+
+  # Package doesn't include tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "microBeesPy" ];
+
+  meta = {
+    description = "Official microBees Python Library";
+    homepage = "https://github.com/microBeesTech/pythonSDK";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2df3ddcf44b..74b098098b20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9195,6 +9195,8 @@ self: super: with self; {
 
   micloud = callPackage ../development/python-modules/micloud { };
 
+  microbeespy = callPackage ../development/python-modules/microbeespy { };
+
   microdata = callPackage ../development/python-modules/microdata { };
 
   microsoft-kiota-abstractions =
