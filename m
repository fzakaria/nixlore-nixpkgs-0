From: =?utf-8?q?Lo=C3=AFc_Reynier?= <contact@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slmd: init at 0.1.5
Date: Fri, 19 Dec 2025 08:58:53 +0000
Message-ID: <472313.patch.80eb4707c797@nixpkgs.nixlore.dev>
In-Reply-To: <472313@nixpkgs.nixlore.dev>
References: <472313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472313/commits/80eb4707c7970dabed274b5ce6e70f0e4e1aba30
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slmd/default.nix           | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/slmd/default.nix

diff --git a/pkgs/development/python-modules/slmd/default.nix b/pkgs/development/python-modules/slmd/default.nix
new file mode 100644
index 000000000000..d1ca9738bd44
--- /dev/null
+++ b/pkgs/development/python-modules/slmd/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "slmd";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-EAvIiNw9QxwJXXTPPc9RH6K1ZCdXiqUz4siyfsZFrWU=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "slmd" ];
+
+  meta = {
+    description = "CLI tool to sort lists in Markdown files";
+    homepage = "https://github.com/lqez/slmd";
+    changelog = "https://github.com/lqez/slmd/blob/main/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ loicreynier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1743ee145726..005e26363f70 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17381,6 +17381,8 @@ self: super: with self; {
 
   slixmpp = callPackage ../development/python-modules/slixmpp { inherit (pkgs) gnupg; };
 
+  slmd = callPackage ../development/python-modules/slmd { };
+
   slob = callPackage ../development/python-modules/slob { };
 
   slovnet = callPackage ../development/python-modules/slovnet { };
