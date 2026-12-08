From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nexus-rpc: rename from nexusrpc
Date: Tue, 08 Dec 2026 01:31:47 +0000
Message-ID: <599045.patch.5848d86f2f45@nixpkgs.nixlore.dev>
In-Reply-To: <599045@nixpkgs.nixlore.dev>
References: <599045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599045/commits/5848d86f2f452ceb7b75da776253d9fe2e518b65
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nexus-rpc/default.nix      | 61 +++++++++++++++++++
 .../python-modules/nexusrpc/default.nix       | 61 -------------------
 .../python-modules/temporalio/default.nix     |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 66 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/development/python-modules/nexus-rpc/default.nix
 delete mode 100644 pkgs/development/python-modules/nexusrpc/default.nix

diff --git a/pkgs/development/python-modules/nexus-rpc/default.nix b/pkgs/development/python-modules/nexus-rpc/default.nix
new file mode 100644
index 000000000000..b1b083b68382
--- /dev/null
+++ b/pkgs/development/python-modules/nexus-rpc/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  nix-update-script,
+  typing-extensions,
+  pyright,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "nexus-rpc";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nexus-rpc";
+    repo = "sdk-python";
+    tag = version;
+    hash = "sha256-m/aHhXqKuc7Iuhn0KPXiydnNP1fRpk9/lLBrKGIFZXE=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    # Patch out uv and run tests directly
+    substituteInPlace tests/test_type_errors.py \
+      --replace-fail '["uv", "run", "pyright",' '["pyright",'
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pyright
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "nexusrpc"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nexus Python SDK";
+    homepage = "https://temporal.io/";
+    changelog = "https://github.com/nexus-rpc/sdk-python/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jpds
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/nexusrpc/default.nix b/pkgs/development/python-modules/nexusrpc/default.nix
deleted file mode 100644
index b1b083b68382..000000000000
--- a/pkgs/development/python-modules/nexusrpc/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  nix-update-script,
-  typing-extensions,
-  pyright,
-  pytest-asyncio,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "nexus-rpc";
-  version = "1.5.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "nexus-rpc";
-    repo = "sdk-python";
-    tag = version;
-    hash = "sha256-m/aHhXqKuc7Iuhn0KPXiydnNP1fRpk9/lLBrKGIFZXE=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    # Patch out uv and run tests directly
-    substituteInPlace tests/test_type_errors.py \
-      --replace-fail '["uv", "run", "pyright",' '["pyright",'
-  '';
-
-  build-system = [
-    hatchling
-  ];
-
-  dependencies = [
-    typing-extensions
-  ];
-
-  nativeCheckInputs = [
-    pyright
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "nexusrpc"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Nexus Python SDK";
-    homepage = "https://temporal.io/";
-    changelog = "https://github.com/nexus-rpc/sdk-python/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      jpds
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 79d9c894a179..0b26432035f6 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -11,7 +11,7 @@
   maturin,
 
   # dependencies
-  nexusrpc,
+  nexus-rpc,
   protobuf,
   types-protobuf,
   typing-extensions,
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   env.PROTOC = "${lib.getExe buildPackages.protobuf}";
 
   dependencies = [
-    nexusrpc
+    nexus-rpc
     protobuf
     types-protobuf
     typing-extensions
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f10eb18fcfba..e8cc94f3b120 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -495,6 +495,7 @@ mapAliases {
   netbox-reorder-rack = throw "'netbox-reorder-rack' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
   netbox-routing = throw "'netbox-routing' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
   netbox-topology-views = throw "'netbox-topology-views' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  nexusrpc = warnAlias "'nexusrpc' has been renamed to 'nexus-rpc'" nexus-rpc; # Added 2026-12-08
   ninja-python = throw "'ninja-python' has been renamed to/replaced by 'ninja'"; # Converted to throw 2025-10-29
   nitpick = throw "'nitpick' has been removed because it was unmaintained upstream since 2017 and using python2"; # added 2025-08-25
   nixpkgs = throw "nixpkgs has been removed as its dependency pythonix was removed"; # added 2025-07-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..362ba584b40f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12328,9 +12328,9 @@ self: super: with self; {
 
   nextdns = callPackage ../development/python-modules/nextdns { };
 
-  nexusformat = callPackage ../development/python-modules/nexusformat { };
+  nexus-rpc = callPackage ../development/python-modules/nexus-rpc { };
 
-  nexusrpc = callPackage ../development/python-modules/nexusrpc { };
+  nexusformat = callPackage ../development/python-modules/nexusformat { };
 
   nfcpy = callPackage ../development/python-modules/nfcpy { };
 
