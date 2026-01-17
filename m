From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.litedram: init 2025.12
Date: Sat, 17 Jan 2026 03:05:21 +0000
Message-ID: <480895.patch.2967d0d853ac@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/2967d0d853acf8c53e71f27bacfb78394ab66ae9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litedram/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/litedram/default.nix

diff --git a/pkgs/development/python-modules/litedram/default.nix b/pkgs/development/python-modules/litedram/default.nix
new file mode 100644
index 000000000000..7958bca2d1a5
--- /dev/null
+++ b/pkgs/development/python-modules/litedram/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyyaml,
+  litex,
+}:
+buildPythonPackage rec {
+  pname = "litedram";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "litedram";
+    tag = version;
+    hash = "sha256-aN1QPR/5rg9kTmtTtvXDfbYCPd7mzH4SLXxzdnktR0A=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyyaml
+    litex
+  ];
+
+  meta = {
+    description = "Small footprint and configurable DRAM core";
+    homepage = "https://github.com/enjoy-digital/litedram";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bff8056c5a4..571f786e418b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8814,6 +8814,12 @@ self: super: with self; {
 
   lit = callPackage ../development/python-modules/lit { };
 
+  litedram = callPackage ../development/python-modules/litedram { };
+
+  liteeth = callPackage ../development/python-modules/liteeth { };
+
+  liteiclink = callPackage ../development/python-modules/liteiclink { };
+
   litellm = callPackage ../development/python-modules/litellm { };
 
   litemapy = callPackage ../development/python-modules/litemapy { };
