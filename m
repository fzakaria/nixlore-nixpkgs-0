From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ouilookup: init at 0.3.1
Date: Wed, 04 Nov 2026 00:10:14 +0000
Message-ID: <582911.patch.c39d4edc215d@nixpkgs.nixlore.dev>
In-Reply-To: <582911@nixpkgs.nixlore.dev>
References: <582911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582911/commits/c39d4edc215d131d6e92859960ef6e53d6f87e77
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../python-modules/ouilookup/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/ouilookup/default.nix

diff --git a/pkgs/development/python-modules/ouilookup/default.nix b/pkgs/development/python-modules/ouilookup/default.nix
new file mode 100644
index 000000000000..74cdcd882e20
--- /dev/null
+++ b/pkgs/development/python-modules/ouilookup/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ouilookup";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ndejong";
+    repo = "ouilookup";
+    tag = finalAttrs.version;
+    hash = "sha256-KQMEB5cSG/j0r0vhqDKnRwyGvagkkraG3FCK6cEhavE=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ouilookup" ];
+
+  meta = {
+    description = "Library and CLI for looking up MAC address vendors from the IEEE OUI registry";
+    homepage = "https://github.com/ndejong/ouilookup";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a587565dd2c1..965ebc7b07bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13191,6 +13191,8 @@ self: super: with self; {
 
   otxv2 = callPackage ../development/python-modules/otxv2 { };
 
+  ouilookup = callPackage ../development/python-modules/ouilookup { };
+
   ouman-eh-800-api = callPackage ../development/python-modules/ouman-eh-800-api { };
 
   ourgroceries = callPackage ../development/python-modules/ourgroceries { };
