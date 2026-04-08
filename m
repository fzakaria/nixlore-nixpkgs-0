From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pytokens: init at 0.4.1
Date: Wed, 08 Apr 2026 21:27:56 +0000
Message-ID: <508073.patch.189b580b3057@nixpkgs.nixlore.dev>
In-Reply-To: <508073@nixpkgs.nixlore.dev>
References: <508073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508073/commits/189b580b3057794bc14919cb892b302bf59944e4
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytokens/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytokens/default.nix

diff --git a/pkgs/development/python-modules/pytokens/default.nix b/pkgs/development/python-modules/pytokens/default.nix
new file mode 100644
index 000000000000..f010f8b904b7
--- /dev/null
+++ b/pkgs/development/python-modules/pytokens/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mypy,
+  setuptools,
+  wheel,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pytokens";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tusharsadhwani";
+    repo = "pytokens";
+    tag = finalAttrs.version;
+    hash = "sha256-DOCOoZ3T7qh8me1vn7qYlEMiyc31d77sf1/5RsW5sUg=";
+  };
+
+  build-system = [
+    mypy
+    setuptools
+    wheel
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "pytokens" ];
+
+  meta = {
+    description = "Fast, spec-compliant tokenizer for modern Python syntax";
+    homepage = "https://github.com/tusharsadhwani/pytokens";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6c0972f1506..e209b0146ea9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16105,6 +16105,8 @@ self: super: with self; {
 
   pytmx = callPackage ../development/python-modules/pytmx { };
 
+  pytokens = callPackage ../development/python-modules/pytokens { };
+
   pytomlpp = callPackage ../development/python-modules/pytomlpp { };
 
   pytomorrowio = callPackage ../development/python-modules/pytomorrowio { };
