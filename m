From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asynch: init at 0.3.1
Date: Tue, 30 Jun 2026 10:55:27 +0000
Message-ID: <536995.patch.512c024af10f@nixpkgs.nixlore.dev>
In-Reply-To: <536995@nixpkgs.nixlore.dev>
References: <536995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536995/commits/512c024af10f01e9763fdcc0f5973af559bc2f21
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asynch/default.nix         | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/asynch/default.nix

diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
new file mode 100644
index 000000000000..e0cf7a744780
--- /dev/null
+++ b/pkgs/development/python-modules/asynch/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  ciso8601,
+  leb128,
+  lz4,
+  pytz,
+  tzlocal,
+  zstd,
+  clickhouse-cityhash,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "asynch";
+  version = "0.3.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-2Ls8F5OnSi6dRMx+hAbq0884GMEezW2EBbcCsjFIxYQ=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    ciso8601
+    leb128
+    lz4
+    pytz
+    tzlocal
+    zstd
+  ];
+
+  pythonRelaxDeps = [ "pytz" ];
+
+  optional-dependencies = {
+    compression = [
+      clickhouse-cityhash
+    ];
+  };
+
+  pythonImportsCheck = [
+    "asynch"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An asyncio driver for ClickHouse with native TCP support";
+    homepage = "https://pypi.org/project/asynch";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81b1bd4dac5a..931702ec6e5e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1224,6 +1224,8 @@ self: super: with self; {
 
   asyncer = callPackage ../development/python-modules/asyncer { };
 
+  asynch = callPackage ../development/python-modules/asynch { };
+
   asyncinotify = callPackage ../development/python-modules/asyncinotify { };
 
   asyncio-dgram = callPackage ../development/python-modules/asyncio-dgram { };
