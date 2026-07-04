From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.knx-telegram-store: init at 0.4.0
Date: Sat, 04 Jul 2026 22:50:29 +0000
Message-ID: <538525.patch.6f8e12d2907f@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/6f8e12d2907fc42ea6bc0ea45c33888ab7316b27
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../knx-telegram-store/default.nix            | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/knx-telegram-store/default.nix

diff --git a/pkgs/development/python-modules/knx-telegram-store/default.nix b/pkgs/development/python-modules/knx-telegram-store/default.nix
new file mode 100644
index 000000000000..cdbda0cf2b4b
--- /dev/null
+++ b/pkgs/development/python-modules/knx-telegram-store/default.nix
@@ -0,0 +1,61 @@
+{
+  aiosqlite,
+  asyncpg,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  pytest-cov-stub,
+  setuptools,
+  sqlalchemy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "knx-telegram-store";
+  version = "0.4.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "XKNX";
+    repo = "knx-telegram-store";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t4Bmm5n9+XSBiR2Rvm6UKAKweH9fQuZwaNqG1W2q3Co=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  optional-dependencies = {
+    postgres = [
+      asyncpg
+      sqlalchemy
+    ];
+    sqlite = [
+      aiosqlite
+      sqlalchemy
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.sqlite;
+
+  pythonImportsCheck = [
+    "knx_telegram_store"
+  ];
+
+  meta = {
+    description = "Standalone, host-agnostic Python library for KNX telegram persistence";
+    homepage = "https://github.com/XKNX/knx-telegram-store";
+    changelog = "https://github.com/XKNX/knx-telegram-store/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b68f61638724..33a6856db31c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8633,6 +8633,8 @@ self: super: with self; {
 
   knx-frontend = callPackage ../development/python-modules/knx-frontend { };
 
+  knx-telegram-store = callPackage ../development/python-modules/knx-telegram-store { };
+
   kokoro = callPackage ../development/python-modules/kokoro { };
 
   kombu = callPackage ../development/python-modules/kombu { };
