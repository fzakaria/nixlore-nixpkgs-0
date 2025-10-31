From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/64] python3Packages.pynintendoparental: init at 1.1.3
Date: Fri, 31 Oct 2025 22:50:24 +0000
Message-ID: <457380.patch.6795a283dd3a@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/6795a283dd3aa1932d961f409b7086d4bf823a14
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pynintendoparental/default.nix            | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynintendoparental/default.nix

diff --git a/pkgs/development/python-modules/pynintendoparental/default.nix b/pkgs/development/python-modules/pynintendoparental/default.nix
new file mode 100644
index 000000000000..a3c81a46cfdf
--- /dev/null
+++ b/pkgs/development/python-modules/pynintendoparental/default.nix
@@ -0,0 +1,40 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  python-dotenv,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pynintendoparental";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pantherale0";
+    repo = "pynintendoparental";
+    tag = version;
+    hash = "sha256-mH34BcbK3qyB2sAmVyAQz6GhI+xWAdRHagZzLVI9gr8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  pythonImportsCheck = [ "pynintendoparental" ];
+
+  # test.py connects to the actual API
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/pantherale0/pynintendoparental/releases/tag/${src.tag}";
+    description = "Python module to interact with Nintendo Parental Controls";
+    homepage = "https://github.com/pantherale0/pynintendoparental";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b134bed6a474..8710e040d5bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13720,6 +13720,8 @@ self: super: with self; {
 
   pynina = callPackage ../development/python-modules/pynina { };
 
+  pynintendoparental = callPackage ../development/python-modules/pynintendoparental { };
+
   pynipap = callPackage ../development/python-modules/pynipap { };
 
   pynisher = callPackage ../development/python-modules/pynisher { };
