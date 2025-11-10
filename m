From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] systemrdl-compiler: init at 1.32.1
Date: Mon, 10 Nov 2025 20:01:06 +0000
Message-ID: <460459.patch.7c0de1840115@nixpkgs.nixlore.dev>
In-Reply-To: <460459@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459/commits/7c0de184011562939b883ea37d0e1a0c29261003
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemrdl-compiler/default.nix            | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/systemrdl-compiler/default.nix

diff --git a/pkgs/development/python-modules/systemrdl-compiler/default.nix b/pkgs/development/python-modules/systemrdl-compiler/default.nix
new file mode 100644
index 000000000000..70430c4777b2
--- /dev/null
+++ b/pkgs/development/python-modules/systemrdl-compiler/default.nix
@@ -0,0 +1,45 @@
+{
+  antlr4-python3-runtime,
+  buildPythonPackage,
+  colorama,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  markdown,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "systemrdl-compiler";
+  version = "1.32.1";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SystemRDL";
+    repo = "systemrdl-compiler";
+    tag = "v${version}";
+    hash = "sha256-BTONBzNE9GfBeallS6P4E1ukPs2EzFa31/SpxEjXmKw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    antlr4-python3-runtime
+    colorama
+    markdown
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "SystemRDL 2.0 language compiler front-end";
+    homepage = "https://systemrdl-compiler.readthedocs.io/en/stable/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc2b67eca4f2..2432cdf4084a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18341,6 +18341,8 @@ self: super: with self; {
 
   systemdunitparser = callPackage ../development/python-modules/systemdunitparser { };
 
+  systemrdl-compiler = callPackage ../development/python-modules/systemrdl-compiler { };
+
   sysv-ipc = callPackage ../development/python-modules/sysv-ipc { };
 
   t61codec = callPackage ../development/python-modules/t61codec { };
