From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.friendly-traceback: init at 0-unstable-2025-04-13
Date: Fri, 25 Sep 2026 07:53:30 +0000
Message-ID: <566754.patch.94783c7eb265@nixpkgs.nixlore.dev>
In-Reply-To: <566754@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754/commits/94783c7eb2653145b4d1050d0ed5fd78b23bcdec
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../friendly-traceback/default.nix            | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/friendly-traceback/default.nix

diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
new file mode 100644
index 000000000000..652d8b32c481
--- /dev/null
+++ b/pkgs/development/python-modules/friendly-traceback/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  asttokens,
+  executing,
+  pure-eval,
+  stack-data,
+}:
+
+buildPythonPackage {
+  pname = "friendly-traceback";
+  version = "0-unstable-2025-04-13";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "friendly-traceback";
+    repo = "friendly-traceback";
+    rev = "bba8fc43c4caa4b64e8800e0b1f7ed39e0276170";
+    hash = "sha256-ThYE4JVPzTmot9mYB2LN2NmU/Wqd71Spv9+VAP9/Zp0=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    asttokens
+    executing
+    pure-eval
+    stack-data
+  ];
+
+  pythonImportsCheck = [
+    "friendly_traceback"
+  ];
+
+  meta = {
+    description = "Friendlier Python tracebacks";
+    homepage = "https://github.com/friendly-traceback/friendly-traceback";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sinavir ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33447fd4ffaa..bcc29b294f5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6524,6 +6524,8 @@ self: super: with self; {
 
   frida-python = callPackage ../development/python-modules/frida-python { };
 
+  friendly-traceback = callPackage ../development/python-modules/friendly-traceback { };
+
   frigidaire = callPackage ../development/python-modules/frigidaire { };
 
   frilouz = callPackage ../development/python-modules/frilouz { };
