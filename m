From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.trame: init at version 3.12.0
Date: Thu, 30 Jul 2026 11:53:00 +0000
Message-ID: <547377.patch.abdfb555c245@nixpkgs.nixlore.dev>
In-Reply-To: <547377@nixpkgs.nixlore.dev>
References: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377/commits/abdfb555c245fc9a1d10a5c29be873afd3a99bef
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame/default.nix          | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame/default.nix

diff --git a/pkgs/development/python-modules/trame/default.nix b/pkgs/development/python-modules/trame/default.nix
new file mode 100644
index 000000000000..94858c2e4fbe
--- /dev/null
+++ b/pkgs/development/python-modules/trame/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  pyyaml,
+  wslink,
+  trame-common,
+  trame-server,
+  trame-client,
+}:
+buildPythonPackage (finalAttrs: {
+  name = "trame";
+  version = "3.12.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kitware";
+    repo = "trame";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U58Tq4/NVcFCZ2vTjilbabnbQhlEf2QS/e/7Zy5l5YU=";
+  };
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    wheel
+  ];
+  propagatedBuildInputs = [
+    pyyaml
+    wslink
+    trame-common
+    trame-server
+    trame-client
+  ];
+
+  pythonImportsCheck = [
+    "trame.app"
+    "trame.assets"
+    "trame.env"
+    "trame.modules"
+    "trame.tools"
+    "trame.ui"
+    "trame.utils"
+    "trame.widgets"
+  ];
+
+  meta = {
+    description = "Trame lets you weave various components and technologies into a Web Application solely written in Python";
+    homepage = "https://github.com/kitware/trame";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68d1d454f8ae..3f86e70fbd36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20583,6 +20583,8 @@ self: super: with self; {
 
   trakit = callPackage ../development/python-modules/trakit { };
 
+  trame = callPackage ../development/python-modules/trame { };
+
   trame-client = callPackage ../development/python-modules/trame-client { };
 
   trame-common = callPackage ../development/python-modules/trame-common { };
