From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.repl-session: init at 0.2.0
Date: Thu, 09 Jul 2026 16:22:04 +0000
Message-ID: <540045.patch.dd761b1034bc@nixpkgs.nixlore.dev>
In-Reply-To: <540045@nixpkgs.nixlore.dev>
References: <540045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540045/commits/dd761b1034bc64c6c5c16e4430d8309d654aecb4
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/repl-session/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/repl-session/default.nix

diff --git a/pkgs/development/python-modules/repl-session/default.nix b/pkgs/development/python-modules/repl-session/default.nix
new file mode 100644
index 000000000000..94f53e7734b5
--- /dev/null
+++ b/pkgs/development/python-modules/repl-session/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  argh,
+  msgspec,
+  pexpect,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "repl-session";
+  version = "0.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "entangled";
+    repo = "repl-session";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U3BiPyspDG0cSo6/3PvZ7++FNObWYVj/BHoT+f7CNXg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    argh
+    msgspec
+    pexpect
+  ];
+
+  pythonImportsCheck = [
+    "repl_session"
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Runs a session with a Read-Eval-Print-Loop (REPL)";
+    homepage = "https://github.com/entangled/repl-session";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mjm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70a41f9520cb..18fb5f9e3328 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17262,6 +17262,8 @@ self: super: with self; {
 
   repl-python-wakatime = callPackage ../development/python-modules/repl-python-wakatime { };
 
+  repl-session = callPackage ../development/python-modules/repl-session { };
+
   replicate = callPackage ../development/python-modules/replicate { };
 
   reportlab = callPackage ../development/python-modules/reportlab { };
