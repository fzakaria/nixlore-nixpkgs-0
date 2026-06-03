From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.ida-netnode: init at 3.0.0
Date: Wed, 03 Jun 2026 14:42:49 +0000
Message-ID: <527591.patch.72297ac71450@nixpkgs.nixlore.dev>
In-Reply-To: <527591@nixpkgs.nixlore.dev>
References: <527591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527591/commits/72297ac714501108b4b339d2fd160acffa0a8d0f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Humane API for storing and accessing persistent data in IDA Pro
databases

https://github.com/williballenthin/ida-netnode
---
 .../python-modules/ida-netnode/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/ida-netnode/default.nix

diff --git a/pkgs/development/python-modules/ida-netnode/default.nix b/pkgs/development/python-modules/ida-netnode/default.nix
new file mode 100644
index 000000000000..42d75c4068c1
--- /dev/null
+++ b/pkgs/development/python-modules/ida-netnode/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ida-netnode";
+  version = "3.0.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "williballenthin";
+    repo = "ida-netnode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hXApNeeDYHX41zuYDpSNqSXdM/c8DoVXuB6NMqYf7iU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  # Module has no test and requires IDA to be installed
+  doCheck = false;
+
+  # pythonImportsCheck = [ "netnode"];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Humane API for storing and accessing persistent data in IDA Pro databases";
+    homepage = "https://github.com/williballenthin/ida-netnode";
+    changelog = "https://github.com/williballenthin/ida-netnode/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5657b4020b3a..226b9a9593ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7497,6 +7497,8 @@ self: super: with self; {
 
   ida-hcli = callPackage ../development/python-modules/ida-hcli { };
 
+  ida-netnode = callPackage ../development/python-modules/ida-netnode { };
+
   ida-settings = callPackage ../development/python-modules/ida-settings { };
 
   idapro = callPackage ../development/python-modules/idapro { };
