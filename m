From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.crcmod-plus: init at 2.3.6
Date: Thu, 05 Feb 2026 16:52:49 +0000
Message-ID: <487343.patch.dd719c9c8684@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/dd719c9c8684cf7065bb643f174d46b6a1c04200
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crcmod-plus/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/crcmod-plus/default.nix

diff --git a/pkgs/development/python-modules/crcmod-plus/default.nix b/pkgs/development/python-modules/crcmod-plus/default.nix
new file mode 100644
index 000000000000..96d886b4662f
--- /dev/null
+++ b/pkgs/development/python-modules/crcmod-plus/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "crcmod-plus";
+  version = "2.3.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ntamas";
+    repo = "crcmod-plus";
+    tag = finalAttrs.version;
+    hash = "sha256-FqdS3PWFZ0aQ9Ks7l+XIwJ9dzoztiKo3HXKqcbe9bVA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "crcmod" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Modernized CRC generator, drop-in replacement for crcmod";
+    homepage = "https://github.com/ntamas/crcmod-plus";
+    changelog = "https://github.com/ntamas/crcmod-plus/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 561d0b6a29fe..5bb9392dcead 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3859,6 +3859,8 @@ self: super: with self; {
 
   crcmod = callPackage ../development/python-modules/crcmod { };
 
+  crcmod-plus = callPackage ../development/python-modules/crcmod-plus { };
+
   credstash = callPackage ../development/python-modules/credstash { };
 
   credsweeper = callPackage ../development/python-modules/credsweeper { };
