From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] python3Packages.pynintendoauth: init at 1.0.2
Date: Sat, 20 Dec 2025 10:31:22 +0000
Message-ID: <472664.patch.52a24d315632@nixpkgs.nixlore.dev>
In-Reply-To: <472664@nixpkgs.nixlore.dev>
References: <472664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472664/commits/52a24d3156325067d0f150d882c05e18dc389d0d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynintendoauth/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynintendoauth/default.nix

diff --git a/pkgs/development/python-modules/pynintendoauth/default.nix b/pkgs/development/python-modules/pynintendoauth/default.nix
new file mode 100644
index 000000000000..c235e38e9f30
--- /dev/null
+++ b/pkgs/development/python-modules/pynintendoauth/default.nix
@@ -0,0 +1,44 @@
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
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pantherale0";
+    repo = "pynintendoauth";
+    tag = version;
+    hash = "sha256-1GCeFaHHdU98ar6QLwyBI7Smzlj5XvyqPhC7Ev8uvmE=";
+  };
+
+  postPatch = ''
+    substituteInPlace pynintendoauth/_version.py \
+      --replace-fail '__version__ = "1.0.0"' '__version__ = "${version}"'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "pynintendoauth" ];
+
+  # upstream has no unit tests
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
index 1743ee145726..2b37e1e7c05d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13970,6 +13970,8 @@ self: super: with self; {
 
   pynina = callPackage ../development/python-modules/pynina { };
 
+  pynintendoauth = callPackage ../development/python-modules/pynintendoauth { };
+
   pynintendoparental = callPackage ../development/python-modules/pynintendoparental { };
 
   pynipap = callPackage ../development/python-modules/pynipap { };
