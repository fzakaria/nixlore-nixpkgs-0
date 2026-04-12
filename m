From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.synthetic-home: init at 5.0.2
Date: Sun, 12 Apr 2026 22:46:54 +0000
Message-ID: <509407.patch.bcc3b7065c1c@nixpkgs.nixlore.dev>
In-Reply-To: <509407@nixpkgs.nixlore.dev>
References: <509407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509407/commits/bcc3b7065c1ca1a275a498363f5857e7bdf81f85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for managing synthetic home device registry

https://github.com/allenporter/synthetic-home
---
 .../python-modules/synthetic-home/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/synthetic-home/default.nix

diff --git a/pkgs/development/python-modules/synthetic-home/default.nix b/pkgs/development/python-modules/synthetic-home/default.nix
new file mode 100644
index 000000000000..6c974e90bdd7
--- /dev/null
+++ b/pkgs/development/python-modules/synthetic-home/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mashumaro,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-slugify,
+  pyyaml,
+  setuptools,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "synthetic-home";
+  version = "5.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "allenporter";
+    repo = "synthetic-home";
+    tag = finalAttrs.version;
+    hash = "sha256-u5suLTK7Cdp6IKVxnmiw8p+xQiXV5nfc6QUvpqCyxTk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    python-slugify
+    pyyaml
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "synthetic_home" ];
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  meta = {
+    description = "Library for managing synthetic home device registry";
+    homepage = "https://github.com/allenporter/synthetic-home";
+    changelog = "https://github.com/allenporter/synthetic-home/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91208e3b4e53..fe3d43516de8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18904,6 +18904,8 @@ self: super: with self; {
 
   synology-srm = callPackage ../development/python-modules/synology-srm { };
 
+  synthetic-home = callPackage ../development/python-modules/synthetic-home { };
+
   syrupy = callPackage ../development/python-modules/syrupy { };
 
   syslog-rfc5424-formatter = callPackage ../development/python-modules/syslog-rfc5424-formatter { };
