From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pynintendoauth: init at 1.0.0
Date: Mon, 10 Nov 2025 04:21:54 +0000
Message-ID: <460246.patch.5919e31e0301@nixpkgs.nixlore.dev>
In-Reply-To: <460246@nixpkgs.nixlore.dev>
References: <460246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460246/commits/5919e31e0301ae88c5206f483cccc112713717fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynintendoauth/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynintendoauth/default.nix

diff --git a/pkgs/development/python-modules/pynintendoauth/default.nix b/pkgs/development/python-modules/pynintendoauth/default.nix
new file mode 100644
index 000000000000..ca9a7fec0fec
--- /dev/null
+++ b/pkgs/development/python-modules/pynintendoauth/default.nix
@@ -0,0 +1,39 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pynintendoauth";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pantherale0";
+    repo = "pynintendoauth";
+    tag = version;
+    hash = "sha256-8lyIf4T74Z3jhUL7AKSePsDmSVylmIgQ//pZYgYJBdw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "pynintendoauth" ];
+
+  # test.py connects to the actual API
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/pantherale0/pynintendoauth/releases/tag/${src.tag}";
+    description = "Python module to provide APIs to authenticate with Nintendo services";
+    homepage = "https://github.com/pantherale0/pynintendoauth";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bde77dda5bc1..59798c57bc09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13747,6 +13747,8 @@ self: super: with self; {
 
   pynina = callPackage ../development/python-modules/pynina { };
 
+  pynintendoauth = callPackage ../development/python-modules/pynintendoauth { };
+
   pynintendoparental = callPackage ../development/python-modules/pynintendoparental { };
 
   pynipap = callPackage ../development/python-modules/pynipap { };
