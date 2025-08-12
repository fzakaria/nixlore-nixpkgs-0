From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Tue, 12 Aug 2025 08:15:20 +0000
Message-ID: <433029.patch.4c8782880f04@nixpkgs.nixlore.dev>
In-Reply-To: <433029@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029/commits/4c8782880f04c1972fd0794264ee2fb6e0e1a19b
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../sebaubuntu-libs/default.nix               | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/sebaubuntu-libs/default.nix

diff --git a/pkgs/development/python-modules/sebaubuntu-libs/default.nix b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
new file mode 100644
index 000000000000..df9cf1f1df4a
--- /dev/null
+++ b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  android-image-kitchen,
+  gitpython,
+  poetry-core,
+  pyelftools,
+  requests,
+}:
+
+buildPythonPackage {
+  pname = "sebaubuntu-libs";
+  version = "1.5.0-unstable-2025-07-25";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sebaubuntu-python";
+    repo = "sebaubuntu_libs";
+    rev = "d71307e3bf57d2941e729aa5aa67d7d37b217d89";
+    hash = "sha256-jbgYdAvYZH6Rqfof9NIYk53ffeKh3WbZ96YellGWbLI=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    gitpython
+    pyelftools
+    requests
+  ];
+
+  patchPhase = ''
+    # Patch libaik to use AIK from nixpkgs
+    substituteInPlace sebaubuntu_libs/libaik/__init__.py \
+      --replace-fail \
+        "Repo.clone_from(AIK_REPO, self.path)" \
+        "check_output(f'ln -s ${android-image-kitchen}/* {self.path}', \
+          shell=True, stderr=STDOUT)" \
+      --replace-fail \
+        'command = [self.path / script, "--nosudo", *args]' \
+        'command = [self.path / script, "--local", "--nosudo", *args]' \
+      --replace-fail \
+        'return check_output(command, stderr=STDOUT, universal_newlines=True, encoding="utf-8")' \
+        'return check_output(command, stderr=STDOUT, universal_newlines=True, encoding="utf-8", \
+          cwd=self.path)'
+  '';
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "sebaubuntu_libs" ];
+
+  meta = {
+    description = "SebaUbuntu's shared libs";
+    homepage = "https://github.com/sebaubuntu-python/sebaubuntu_libs";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05ae537ebe0e..1563da730f22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16550,6 +16550,8 @@ self: super: with self; {
 
   seatconnect = callPackage ../development/python-modules/seatconnect { };
 
+  sebaubuntu-libs = callPackage ../development/python-modules/sebaubuntu-libs { };
+
   seccomp = callPackage ../development/python-modules/seccomp { };
 
   secp256k1 = callPackage ../development/python-modules/secp256k1 { inherit (pkgs) secp256k1; };
