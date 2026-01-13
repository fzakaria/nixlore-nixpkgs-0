From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.hatasm: init at 1.0.0-unstable-2026-01-05
Date: Tue, 13 Jan 2026 18:18:39 +0000
Message-ID: <479770.patch.65d11b3d370e@nixpkgs.nixlore.dev>
In-Reply-To: <479770@nixpkgs.nixlore.dev>
References: <479770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479770/commits/65d11b3d370e133834ff1e24912fcfce7b34c721
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assembler and disassembler that provides support for all common
architectures

https://github.com/EntySec/HatAsm
---
 .../python-modules/hatasm/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatasm/default.nix

diff --git a/pkgs/development/python-modules/hatasm/default.nix b/pkgs/development/python-modules/hatasm/default.nix
new file mode 100644
index 000000000000..105328a91cd4
--- /dev/null
+++ b/pkgs/development/python-modules/hatasm/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  badges,
+  buildPythonPackage,
+  capstone,
+  fetchFromGitHub,
+  keystone-engine,
+  lief,
+  pyelftools,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hatasm";
+  version = "1.0.0-unstable-2026-01-05";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "EntySec";
+    repo = "HatAsm";
+    # https://github.com/EntySec/HatAsm/issues/2
+    rev = "c8ec79e533a2dd489de86cefc168fce576f21f1a";
+    hash = "sha256-PqQRe01cZMEOBjkbBqnb9jXcdSQ3LSSJtwwaP0ITgKg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    badges
+    capstone
+    keystone-engine
+    lief
+    pyelftools
+  ];
+
+  pythonImportsCheck = [ "hatasm" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Assembler and disassembler that provides support for all common architectures";
+    homepage = "https://github.com/EntySec/HatAsm";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d35fd7a55dc7..864d5d5eb910 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6759,6 +6759,8 @@ self: super: with self; {
 
   hassil = callPackage ../development/python-modules/hassil { };
 
+  hatasm = callPackage ../development/python-modules/hatasm { };
+
   hatasmota = callPackage ../development/python-modules/hatasmota { };
 
   hatch-autorun = callPackage ../development/python-modules/hatch-autorun { };
