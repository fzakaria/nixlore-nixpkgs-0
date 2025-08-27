From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.thinkingcleaner: init at 0.0.3
Date: Wed, 27 Aug 2025 06:03:22 +0000
Message-ID: <437408.patch.bf4b1b86b09c@nixpkgs.nixlore.dev>
In-Reply-To: <437408@nixpkgs.nixlore.dev>
References: <437408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437408/commits/bf4b1b86b09c0d196300a6780627e2cd079b18e1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pythinkingcleaner/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythinkingcleaner/default.nix

diff --git a/pkgs/development/python-modules/pythinkingcleaner/default.nix b/pkgs/development/python-modules/pythinkingcleaner/default.nix
new file mode 100644
index 000000000000..c729f19aadd7
--- /dev/null
+++ b/pkgs/development/python-modules/pythinkingcleaner/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pythinkingcleaner";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TheRealLink";
+    repo = "pythinkingcleaner";
+    tag = version;
+    hash = "sha256-YaHBZwJvgI3uFkFtZ4KWrKKGRPuNhBBrhCvGC65Jsks=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pythinkingcleaner" ];
+
+  meta = {
+    description = "Library to control ThinkingCleaner devices";
+    homepage = "https://github.com/TheRealLink/pythinkingcleaner";
+    changelog = "https://github.com/TheRealLink/pythinkingcleaner/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57f028e1f2fe..033077fd157c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14531,6 +14531,8 @@ self: super: with self; {
 
   pytestcache = callPackage ../development/python-modules/pytestcache { };
 
+  pythinkingcleaner = callPackage ../development/python-modules/pythinkingcleaner { };
+
   python-aodhclient = callPackage ../development/python-modules/python-aodhclient { };
 
   python-apt = callPackage ../development/python-modules/python-apt { };
