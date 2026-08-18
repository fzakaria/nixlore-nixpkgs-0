From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages.hatch-tryton: init at 0.1.1
Date: Tue, 18 Aug 2026 19:12:33 +0000
Message-ID: <554025.patch.13cdba908557@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/13cdba90855767a146abc0973d6354c932c73fc2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hatchling plugin for Tryton

https://pypi.org/project/hatch-tryton
---
 .../python-modules/hatch-tryton/default.nix   | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-tryton/default.nix

diff --git a/pkgs/development/python-modules/hatch-tryton/default.nix b/pkgs/development/python-modules/hatch-tryton/default.nix
new file mode 100644
index 000000000000..30301055fd67
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-tryton/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hatch-tryton";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "hatch_tryton";
+    inherit (finalAttrs) version;
+    hash = "sha256-0NccQKXyC811K+90Pn1xPBUASQ/zzAripwnv9jnpA0U=";
+  };
+
+  build-system = [ hatchling ];
+
+  buildInputs = [ hatchling ];
+
+  pythonImportsCheck = [ "hatch_tryton" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hatchling plugin for Tryton";
+    homepage = "https://pypi.org/project/hatch-tryton";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ab363dfe115..2a6bcaa58c91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7579,6 +7579,8 @@ self: super: with self; {
 
   hatch-sphinx = callPackage ../development/python-modules/hatch-sphinx { };
 
+  hatch-tryton = callPackage ../development/python-modules/hatch-tryton { };
+
   hatch-vcs = callPackage ../development/python-modules/hatch-vcs { };
 
   hatchling = callPackage ../development/python-modules/hatchling { };
