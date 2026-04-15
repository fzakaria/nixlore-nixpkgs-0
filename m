From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jsonalias: init at 0.1.2
Date: Wed, 15 Apr 2026 07:51:28 +0000
Message-ID: <510213.patch.1f5ab16a0ee7@nixpkgs.nixlore.dev>
In-Reply-To: <510213@nixpkgs.nixlore.dev>
References: <510213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510213/commits/1f5ab16a0ee78563d909cd8473cfc41e8490293e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library that defines a Json type alias for Python

https://github.com/kevinheavey/jsonalias
---
 .../python-modules/jsonalias/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsonalias/default.nix

diff --git a/pkgs/development/python-modules/jsonalias/default.nix b/pkgs/development/python-modules/jsonalias/default.nix
new file mode 100644
index 000000000000..20f58b3e20f3
--- /dev/null
+++ b/pkgs/development/python-modules/jsonalias/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jsonalias";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kevinheavey";
+    repo = "jsonalias";
+    tag = finalAttrs.version;
+    hash = "sha256-1Pb0VpwnAZiv3z+Ur6FS0LV4D9xKvrfAdUtulvr6ACg=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "jsonalias" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Library that defines a Json type alias for Python";
+    homepage = "https://github.com/kevinheavey/jsonalias";
+    changelog = "https://github.com/kevinheavey/jsonalias/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19766c3d076b..b706727aafe6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7979,6 +7979,8 @@ self: super: with self; {
 
   jsonable = callPackage ../development/python-modules/jsonable { };
 
+  jsonalias = callPackage ../development/python-modules/jsonalias { };
+
   jsonargparse = callPackage ../development/python-modules/jsonargparse { };
 
   jsonconversion = callPackage ../development/python-modules/jsonconversion { };
