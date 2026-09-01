From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.asynch: init at 0.4.0
Date: Tue, 01 Sep 2026 10:22:08 +0000
Message-ID: <558749.patch.4e9afd8fa7f8@nixpkgs.nixlore.dev>
In-Reply-To: <558749@nixpkgs.nixlore.dev>
References: <558749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558749/commits/4e9afd8fa7f8b9bc7128630d76623bd4e103d48c
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: José Luis Lafuente <jl@lafuente.dev>
Co-authored-by: João Santos Reis <joao.reis@tweag.io>
---
 .../python-modules/asynch/default.nix         | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/asynch/default.nix

diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
new file mode 100644
index 000000000000..47da889e7410
--- /dev/null
+++ b/pkgs/development/python-modules/asynch/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  poetry-core,
+  setuptools,
+  cython,
+  ciso8601,
+  tzdata,
+  lz4,
+  tzlocal,
+  zstd,
+  clickhouse-cityhash,
+  stdenv,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "asynch";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "long2ice";
+    repo = "asynch";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-iLhhk7EiNHMVzxlw7HWjS00GwZ8cRXPz3jih1edWde4=";
+  };
+
+  disabled = pythonOlder "3.11";
+
+  build-system = [
+    poetry-core
+    setuptools
+    cython
+  ];
+
+  dependencies = [
+    ciso8601
+    tzlocal
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isWindows) [
+    tzdata
+  ];
+
+  optional-dependencies = {
+    compression = [
+      clickhouse-cityhash
+      lz4
+    ]
+    ++ lib.optionals (pythonOlder "3.14") [
+      zstd
+    ];
+  };
+
+  pythonImportsCheck = [
+    "asynch"
+  ];
+
+  meta = {
+    description = "Asyncio driver for ClickHouse with native TCP support";
+    homepage = "https://github.com/long2ice/asynch";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jlesquembre
+      joaosreis
+    ];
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
