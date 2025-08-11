From: "bdim" <i@bdim.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pymp4: init at 1.4.0
Date: Mon, 11 Aug 2025 17:04:49 +0000
Message-ID: <432872.patch.3465d8deba59@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872/commits/3465d8deba59cf953b675aa27e5a49a361ac16e8
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymp4/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymp4/default.nix

diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
new file mode 100644
index 000000000000..d55b79eefaf7
--- /dev/null
+++ b/pkgs/development/python-modules/pymp4/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  construct,
+}:
+
+buildPythonPackage {
+  pname = "pymp4";
+  version = "1.4.0-unstable-2023-08-07";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "devine-dl";
+    repo = "pymp4";
+    rev = "33dc5d620f361cb49d713b60dcb2686ab8696f91";
+    hash = "sha256-tPIbehjYHg5+S62sorsWow+u/eBkqJYf6xMI8q4vEgY=";
+  };
+
+  pythonRelaxDeps = [ "construct" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ construct ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "pymp4" ];
+
+  meta = {
+    description = "Python library for parsing and manipulating MP4 files";
+    homepage = "https://github.com/devine-dl/pymp4";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bdim404 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef8c6c3b8287..4672ed8ce10e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15119,6 +15119,8 @@ self: super: with self; {
 
   pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3-dicts-uk { };
 
+  pymp4 = callPackage ../development/python-modules/pymp4 { };
+
   pympler = callPackage ../development/python-modules/pympler { };
 
   pymsgbox = callPackage ../development/python-modules/pymsgbox { };
