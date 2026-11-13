From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lessqlite: init at 0.1.4
Date: Fri, 13 Nov 2026 12:59:28 +0000
Message-ID: <587663.patch.54b66b7b1ab9@nixpkgs.nixlore.dev>
In-Reply-To: <587663@nixpkgs.nixlore.dev>
References: <587663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587663/commits/54b66b7b1ab9e04c2dbe8856b05fae53253b2c56
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lessqlite/default.nix      | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/lessqlite/default.nix

diff --git a/pkgs/development/python-modules/lessqlite/default.nix b/pkgs/development/python-modules/lessqlite/default.nix
new file mode 100644
index 000000000000..c149667fd1ec
--- /dev/null
+++ b/pkgs/development/python-modules/lessqlite/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  click,
+  coveralls,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lessqlite";
+  version = "0.1.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dvanderweele";
+    repo = "lessqlite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UtJkQaAwM1NkuKbd8oOx8iW5reuyd33Vdo1ZZYO0VB0=";
+  };
+
+  # Otherwise, fails with:
+  # python3.14 -m wheel: error: unrecognized arguments: unpacked/lessqlite-0.1.1
+  postUnpack = ''
+    rm -r "$sourceRoot/dist"
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    click
+    coveralls
+  ];
+
+  pythonRelaxDeps = [
+    "coveralls"
+  ];
+
+  pythonImportsCheck = [
+    "lessqlite"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A less-like command-line utility for easily paging through SQLite databases";
+    homepage = "https://github.com/dvanderweele/lessqlite";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ atemu ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85d6880c651b..17dec13e0442 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9571,6 +9571,8 @@ self: super: with self; {
 
   lerobot = callPackage ../development/python-modules/lerobot { };
 
+  lessqlite = callPackage ../development/python-modules/lessqlite { };
+
   letpot = callPackage ../development/python-modules/letpot { };
 
   leveldb = callPackage ../development/python-modules/leveldb { };
