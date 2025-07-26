From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.asyncpysupla: init at 0.0.5
Date: Sat, 26 Jul 2025 06:08:40 +0000
Message-ID: <428528.patch.d3a4f9ba08f6@nixpkgs.nixlore.dev>
In-Reply-To: <428528@nixpkgs.nixlore.dev>
References: <428528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428528/commits/d3a4f9ba08f6170519cbe76dbfbbc637a33b38dd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncpysupla/default.nix   | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncpysupla/default.nix

diff --git a/pkgs/development/python-modules/asyncpysupla/default.nix b/pkgs/development/python-modules/asyncpysupla/default.nix
new file mode 100644
index 000000000000..9bea388cd72d
--- /dev/null
+++ b/pkgs/development/python-modules/asyncpysupla/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "asyncpysupla";
+  version = "0.0.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-sRw4qAkHPIIc27FtxIe2vOvSK9PPBJYOZzDLgGYapDc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  # Tests require API credentials and network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "asyncpysupla" ];
+
+  meta = {
+    description = "Simple Supla's OpenAPI async wrapper";
+    homepage = "https://github.com/mwegrzynek/asyncpysupla";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4d46801cb4c3..6e8222bd01e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1047,6 +1047,8 @@ self: super: with self; {
 
   asyncprawcore = callPackage ../development/python-modules/asyncprawcore { };
 
+  asyncpysupla = callPackage ../development/python-modules/asyncpysupla { };
+
   asyncserial = callPackage ../development/python-modules/asyncserial { };
 
   asyncsleepiq = callPackage ../development/python-modules/asyncsleepiq { };
