From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.trame-vuetify: init at version 3.2.1
Date: Thu, 30 Jul 2026 11:53:01 +0000
Message-ID: <547377.patch.f76a1c3bb919@nixpkgs.nixlore.dev>
In-Reply-To: <547377@nixpkgs.nixlore.dev>
References: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377/commits/f76a1c3bb919e92934cab07360df077214fa656c
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-vuetify/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-vuetify/default.nix

diff --git a/pkgs/development/python-modules/trame-vuetify/default.nix b/pkgs/development/python-modules/trame-vuetify/default.nix
new file mode 100644
index 000000000000..54196f2b0a77
--- /dev/null
+++ b/pkgs/development/python-modules/trame-vuetify/default.nix
@@ -0,0 +1,44 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  wheel,
+  trame-client,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "trame-vuetify";
+  version = "3.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kitware";
+    repo = "trame-vuetify";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z3E5KTdYmFdfkLHR4FIH3JX2NvQm+9whTRdFsv2gJyk=";
+  };
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    wheel
+  ];
+  propagatedBuildInputs = [
+    trame-client
+  ];
+
+  pythonImportsCheck = [
+    "trame_vuetify.module"
+    "trame_vuetify.ui"
+    "trame_vuetify.widgets"
+  ];
+
+  meta = {
+    description = "trame-vuetify brings Vuetify UI Material Components into trame";
+    homepage = "https://github.com/kitware/trame-vuetify";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f86e70fbd36..b96b92cac19a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20591,6 +20591,8 @@ self: super: with self; {
 
   trame-server = callPackage ../development/python-modules/trame-server { };
 
+  trame-vuetify = callPackage ../development/python-modules/trame-vuetify { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
