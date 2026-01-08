From: "Dennis Schridde" <heri@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.fints_4: init at 4.2.4
Date: Thu, 08 Jan 2026 14:00:06 +0000
Message-ID: <478074.patch.f05393261e2e@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074/commits/f05393261e2e8d3b8f0734f877b8bc2afb52a91b
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fints/4.nix | 53 +++++++++++++++++++++
 pkgs/top-level/python-packages.nix          |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/fints/4.nix

diff --git a/pkgs/development/python-modules/fints/4.nix b/pkgs/development/python-modules/fints/4.nix
new file mode 100644
index 000000000000..089e022842eb
--- /dev/null
+++ b/pkgs/development/python-modules/fints/4.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  bleach,
+  mt-940,
+  pretix-banktool,
+  requests,
+  sepaxml,
+  pytestCheckHook,
+  pytest-mock,
+}:
+
+buildPythonPackage rec {
+  version = "4.2.4";
+  pname = "fints";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "raphaelm";
+    repo = "python-fints";
+    tag = "v${version}";
+    hash = "sha256-la5vpWBoZ7hZsAyjjCqHpFfOykDVosI/S9amox1dmzY=";
+  };
+
+  pythonRemoveDeps = [ "enum-tools" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bleach
+    mt-940
+    requests
+    sepaxml
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "fints" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  meta = {
+    homepage = "https://github.com/raphaelm/python-fints/";
+    description = "Pure-python FinTS (formerly known as HBCI) implementation";
+    license = lib.licenses.lgpl3Only;
+    inherit (pretix-banktool.meta) maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c92fd0b9d7f3..11a9812d25fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5466,6 +5466,8 @@ self: super: with self; {
 
   fints = callPackage ../development/python-modules/fints { };
 
+  fints_4 = callPackage ../development/python-modules/fints/4.nix { };
+
   finvizfinance = callPackage ../development/python-modules/finvizfinance { };
 
   fiona = callPackage ../development/python-modules/fiona { };
