From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.litepcie: init 2025.12
Date: Sat, 17 Jan 2026 03:05:24 +0000
Message-ID: <480895.patch.e9681d975837@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/e9681d97583777912595d5791e9e0f9a820fd946
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litepcie/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/litepcie/default.nix

diff --git a/pkgs/development/python-modules/litepcie/default.nix b/pkgs/development/python-modules/litepcie/default.nix
new file mode 100644
index 000000000000..1ac07b174ad0
--- /dev/null
+++ b/pkgs/development/python-modules/litepcie/default.nix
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
+  pname = "litepcie";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "litepcie";
+    tag = version;
+    hash = "sha256-Wi/gV7NmLOu8rLNWn4kECcB6gfdlOjOJQy64dwx0Dks=";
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
+    description = "Small footprint and configurable PCIe core";
+    homepage = "https://github.com/enjoy-digital/litepcie";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 571f786e418b..9811ceeea4e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8824,6 +8824,8 @@ self: super: with self; {
 
   litemapy = callPackage ../development/python-modules/litemapy { };
 
+  litepcie = callPackage ../development/python-modules/litepcie { };
+
   litestar = callPackage ../development/python-modules/litestar { };
 
   litestar-htmx = callPackage ../development/python-modules/litestar-htmx { };
