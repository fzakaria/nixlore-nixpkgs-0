From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.hatch-tryton: init at 0.1.1
Date: Wed, 07 Oct 2026 18:13:18 +0000
Message-ID: <571450.patch.7ff48d067ac0@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/7ff48d067ac0b3c0bee96d17d220a935c346da74
X-GitHub-Login: attilaolah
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
index c07acaf83db4..ecb7a279d039 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7575,6 +7575,8 @@ self: super: with self; {
 
   hatch-sphinx = callPackage ../development/python-modules/hatch-sphinx { };
 
+  hatch-tryton = callPackage ../development/python-modules/hatch-tryton { };
+
   hatch-vcs = callPackage ../development/python-modules/hatch-vcs { };
 
   hatchling = callPackage ../development/python-modules/hatchling { };
