From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.litesdcard: init 2025.12
Date: Sat, 17 Jan 2026 03:05:25 +0000
Message-ID: <480895.patch.dd213511b8fe@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/dd213511b8fe86d8e7190e912144160c67e8efe1
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litesdcard/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/litesdcard/default.nix

diff --git a/pkgs/development/python-modules/litesdcard/default.nix b/pkgs/development/python-modules/litesdcard/default.nix
new file mode 100644
index 000000000000..b2893156aa82
--- /dev/null
+++ b/pkgs/development/python-modules/litesdcard/default.nix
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
+  pname = "litesdcard";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "enjoy-digital";
+    repo = "litesdcard";
+    tag = version;
+    hash = "sha256-ELIvG3sX2BQPLRuQx2LJYqnv0EYO102YoHbd0w9t+i8=";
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
+    description = "Small footprint and configurable SDcard core";
+    homepage = "https://github.com/enjoy-digital/litesdcard";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9811ceeea4e0..c599298fd3f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8826,6 +8826,8 @@ self: super: with self; {
 
   litepcie = callPackage ../development/python-modules/litepcie { };
 
+  litesdcard = callPackage ../development/python-modules/litesdcard { };
+
   litestar = callPackage ../development/python-modules/litestar { };
 
   litestar-htmx = callPackage ../development/python-modules/litestar-htmx { };
