From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bbpb: init at 1.4.2
Date: Mon, 24 Aug 2026 22:28:29 +0000
Message-ID: <556240.patch.4562afa2f13f@nixpkgs.nixlore.dev>
In-Reply-To: <556240@nixpkgs.nixlore.dev>
References: <556240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556240/commits/4562afa2f13f61eb98dce8134c5b9e4bae0721ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for working with protobuf messages without a protobuf
type definition

https://pypi.org/project/bbpb
---
 .../python-modules/bbpb/default.nix           | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/bbpb/default.nix

diff --git a/pkgs/development/python-modules/bbpb/default.nix b/pkgs/development/python-modules/bbpb/default.nix
new file mode 100644
index 000000000000..e92544a0a68b
--- /dev/null
+++ b/pkgs/development/python-modules/bbpb/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+  poetry-core,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bbpb";
+  version = "1.4.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-A0RpkbxQDPyd0gSebMlImXnhV8Xst5PieTarPVedNJY=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ six ];
+
+  pythonImportsCheck = [ "blackboxprotobuf" ];
+
+  # Would require to switch to GitHub as source
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library for working with protobuf messages without a protobuf type definition";
+    homepage = "https://pypi.org/project/bbpb";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23dc7623b151..2f1e98da4130 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2231,6 +2231,8 @@ self: super: with self; {
 
   bbox = callPackage ../development/python-modules/bbox { };
 
+  bbpb = callPackage ../development/python-modules/bbpb { };
+
   bc-detect-secrets = callPackage ../development/python-modules/bc-detect-secrets { };
 
   bc-jsonpath-ng = callPackage ../development/python-modules/bc-jsonpath-ng { };
