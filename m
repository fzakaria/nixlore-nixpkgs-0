From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.omitempty: init at 0.1.1
Date: Thu, 26 Feb 2026 08:53:54 +0000
Message-ID: <494293.patch.acd64b290f97@nixpkgs.nixlore.dev>
In-Reply-To: <494293@nixpkgs.nixlore.dev>
References: <494293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494293/commits/acd64b290f97a2c89bffdbe0e6b1ad5e05e88eb5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go's omitempty for Python

https://github.com/bfontaine/omitempty
---
 .../python-modules/omitempty/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/omitempty/default.nix

diff --git a/pkgs/development/python-modules/omitempty/default.nix b/pkgs/development/python-modules/omitempty/default.nix
new file mode 100644
index 000000000000..e5f2dbcb4168
--- /dev/null
+++ b/pkgs/development/python-modules/omitempty/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "omitempty";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bfontaine";
+    repo = "omitempty";
+    tag = finalAttrs.version;
+    hash = "sha256-XQ887ArfxXnPJcCksgS5Zkg9VAfGRxu0wapewsnqdpY=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "omitempty" ];
+
+  # Tests are outdated
+  doCheck = false;
+
+  meta = {
+    description = "Go's omitempty for Python";
+    homepage = "https://github.com/bfontaine/omitempty";
+    changelog = "https://github.com/bfontaine/omitempty/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bcb6529dc79..d1fcea480028 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11307,6 +11307,8 @@ self: super: with self; {
 
   omemo-dr = callPackage ../development/python-modules/omemo-dr { };
 
+  omitempty = callPackage ../development/python-modules/omitempty { };
+
   omnikinverter = callPackage ../development/python-modules/omnikinverter { };
 
   omnilogic = callPackage ../development/python-modules/omnilogic { };
