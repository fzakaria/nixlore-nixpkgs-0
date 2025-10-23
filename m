From: "artem" <artem@horizoninvestments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Python3Packages.darker: init at 3.0.0
Date: Thu, 23 Oct 2025 00:40:45 +0000
Message-ID: <454728.patch.60e3895c8182@nixpkgs.nixlore.dev>
In-Reply-To: <454728@nixpkgs.nixlore.dev>
References: <454728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454728/commits/60e3895c818202fd7d630b9493d97af8315b8aa2
X-GitHub-Login: hackeryarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/darker/default.nix         | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/darker/default.nix

diff --git a/pkgs/development/python-modules/darker/default.nix b/pkgs/development/python-modules/darker/default.nix
new file mode 100644
index 000000000000..b8bf3447e763
--- /dev/null
+++ b/pkgs/development/python-modules/darker/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # dependencies
+  toml,
+  typing-extensions,
+  darkgraylib,
+}:
+
+buildPythonPackage rec {
+  pname = "darker";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akaihola";
+    repo = "darker";
+    tag = "v${version}";
+    hash = "sha256-O0WS0HQfwXaO04ciYAkumSCqKkyYTnoW5g3LRhZ8ko8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    toml
+    typing-extensions
+    darkgraylib
+  ];
+
+  meta = {
+    homepage = "https://github.com/akaihola/darker";
+    description = "Incremental formatting for python projects";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hackeryarn ];
+    mainProgram = "darker";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b2cb34cfb1c..b2278d24c8ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3308,6 +3308,8 @@ self: super: with self; {
 
   darkdetect = callPackage ../development/python-modules/darkdetect { };
 
+  darker = callPackage ../development/python-modules/darker { };
+
   darkgraylib = callPackage ../development/python-modules/darkgraylib { };
 
   dartsim = toPythonModule (
