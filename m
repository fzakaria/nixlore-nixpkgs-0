From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysomfymylink: init at 1.1.0
Date: Sat, 05 Sep 2026 05:47:18 +0000
Message-ID: <560120.patch.669e9507c105@nixpkgs.nixlore.dev>
In-Reply-To: <560120@nixpkgs.nixlore.dev>
References: <560120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560120/commits/669e9507c1053124017df88f8dba6af522931ab4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysomfymylink/default.nix  | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysomfymylink/default.nix

diff --git a/pkgs/development/python-modules/pysomfymylink/default.nix b/pkgs/development/python-modules/pysomfymylink/default.nix
new file mode 100644
index 000000000000..605661c3d678
--- /dev/null
+++ b/pkgs/development/python-modules/pysomfymylink/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pysomfymylink";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sslivins";
+    repo = "pysomfymylink";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QIvxp+hszvzYBqjUeuGTpFfJRXwnpo2SVbi49Uh+8Zs=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pysomfymylink" ];
+
+  meta = {
+    description = "Async Python client for the Somfy MyLink Synergy socket API (a maintained rewrite of somfy-mylink-synergy)";
+    homepage = "https://github.com/sslivins/pysomfymylink";
+    changelog = "https://github.com/sslivins/pysomfymylink/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c08adde847c4..36ea28127c7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16231,6 +16231,8 @@ self: super: with self; {
 
   pysoma = callPackage ../development/python-modules/pysoma { };
 
+  pysomfymylink = callPackage ../development/python-modules/pysomfymylink { };
+
   pysonos = callPackage ../development/python-modules/pysonos { };
 
   pysoundfile = self.soundfile; # Alias added 23-06-2019
