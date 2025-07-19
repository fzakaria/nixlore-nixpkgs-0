From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.freesms: init at 0.3.0
Date: Sat, 19 Jul 2025 04:00:33 +0000
Message-ID: <426568.patch.727688de015a@nixpkgs.nixlore.dev>
In-Reply-To: <426568@nixpkgs.nixlore.dev>
References: <426568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426568/commits/727688de015a0b7638e5087a3e85f6e154f857cf
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/freesms/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/freesms/default.nix

diff --git a/pkgs/development/python-modules/freesms/default.nix b/pkgs/development/python-modules/freesms/default.nix
new file mode 100644
index 000000000000..665c90ab6b3c
--- /dev/null
+++ b/pkgs/development/python-modules/freesms/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  httmock,
+}:
+
+buildPythonPackage rec {
+  pname = "freesms";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "bfontaine";
+    repo = "freesms";
+    tag = "v${version}";
+    hash = "sha256-5f5amXH6VVppX9/9DhILdBU8w/6n67EUgBy/zgTEUCM=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    httmock
+  ];
+
+  pythonImportsCheck = [ "freesms" ];
+
+  meta = {
+    description = "Python interface for Free Mobile SMS API";
+    homepage = "https://github.com/bfontaine/freesms";
+    changelog = "https://github.com/bfontaine/freesms/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..224a6ecbbc38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5457,6 +5457,8 @@ self: super: with self; {
 
   freesasa = callPackage ../development/python-modules/freesasa { inherit (pkgs) freesasa; };
 
+  freesms = callPackage ../development/python-modules/freesms { };
+
   freetype-py = callPackage ../development/python-modules/freetype-py { };
 
   freezegun = callPackage ../development/python-modules/freezegun { };
