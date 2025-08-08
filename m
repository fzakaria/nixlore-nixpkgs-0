From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kaiterra-async-client: init at 1.1.0
Date: Fri, 08 Aug 2025 06:31:51 +0000
Message-ID: <431932.patch.bf8fce02ae3b@nixpkgs.nixlore.dev>
In-Reply-To: <431932@nixpkgs.nixlore.dev>
References: <431932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431932/commits/bf8fce02ae3b244a16781441855aa6c3351f2b7f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kaiterra-async-client/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/kaiterra-async-client/default.nix

diff --git a/pkgs/development/python-modules/kaiterra-async-client/default.nix b/pkgs/development/python-modules/kaiterra-async-client/default.nix
new file mode 100644
index 000000000000..9202bedc1c56
--- /dev/null
+++ b/pkgs/development/python-modules/kaiterra-async-client/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "kaiterra-async-client";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Wap+yJaIIwPfOUtbVijr85BU3F/JIN2p7nRWW3tsPP8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  # PyPI tarball doesn't include tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "kaiterra_async_client" ];
+
+  meta = {
+    description = "Async Python client for Kaiterra API";
+    homepage = "https://github.com/Michsior14/python-kaiterra-async-client";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb1a3d6e0f12..82636b9bd410 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7633,6 +7633,8 @@ self: super: with self; {
 
   kaitaistruct = callPackage ../development/python-modules/kaitaistruct { };
 
+  kaiterra-async-client = callPackage ../development/python-modules/kaiterra-async-client { };
+
   kajiki = callPackage ../development/python-modules/kajiki { };
 
   kaldi-active-grammar = callPackage ../development/python-modules/kaldi-active-grammar { };
