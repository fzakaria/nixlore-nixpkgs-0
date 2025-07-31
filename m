From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.zalgolib: init at 0.2.2-unstable-2023-12-13
Date: Thu, 31 Jul 2025 12:36:43 +0000
Message-ID: <429835.patch.080256505e34@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835/commits/080256505e344445f30482531342d456122b048d
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zalgolib/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/zalgolib/default.nix

diff --git a/pkgs/development/python-modules/zalgolib/default.nix b/pkgs/development/python-modules/zalgolib/default.nix
new file mode 100644
index 000000000000..7a9d26f6e0ed
--- /dev/null
+++ b/pkgs/development/python-modules/zalgolib/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "zalgolib";
+  # no tags on github but tagged 0.2.2 on pypi
+  version = "0.2.2-unstable-2023-12-13";
+  disabled = pythonOlder "3.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jivanyatra";
+    repo = "zalgolib";
+    rev = "9dbcc78cdb6612e8ff0664b4024fe28f15874b3a";
+    hash = "sha256-9hSHvFqPIQcUgxxddVnv7tEltvrxatAb6eLxt1NeBxg=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "zalgolib" ];
+
+  # no tests
+
+  meta = {
+    description = "Tools for working with Zalgo-style text";
+    homepage = "https://github.com/jivanyatra/zalgolib/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0aa8bd551388..d04e4b22af71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20544,6 +20544,8 @@ self: super: with self; {
 
   zadnegoale = callPackage ../development/python-modules/zadnegoale { };
 
+  zalgolib = callPackage ../development/python-modules/zalgolib { };
+
   zamg = callPackage ../development/python-modules/zamg { };
 
   zammad-py = callPackage ../development/python-modules/zammad-py { };
