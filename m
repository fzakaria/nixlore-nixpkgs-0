From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/84] python3Packages.pyswitchmate: init at 0.5.1
Date: Mon, 11 Aug 2025 07:14:05 +0000
Message-ID: <432727.patch.2b32119aefce@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/2b32119aefce61ff2afc8896ac78457486d97a6f
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyswitchmate/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyswitchmate/default.nix

diff --git a/pkgs/development/python-modules/pyswitchmate/default.nix b/pkgs/development/python-modules/pyswitchmate/default.nix
new file mode 100644
index 000000000000..e047bc78ddab
--- /dev/null
+++ b/pkgs/development/python-modules/pyswitchmate/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  bleak,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyswitchmate";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Danielhiversen";
+    repo = "pySwitchmate";
+    tag = version;
+    hash = "sha256-14rjlIsSFNP2OzuRamAJw9BaA+Z5EuQBEsrD02uQdFk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ bleak ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "switchmate" ];
+
+  meta = {
+    description = "A library to communicate with Switchmate";
+    homepage = "https://github.com/Danielhiversen/pySwitchmate";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22cea4173cb6..758766c8a9ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14107,6 +14107,8 @@ self: super: with self; {
 
   pyswitchbot = callPackage ../development/python-modules/pyswitchbot { };
 
+  pyswitchmate = callPackage ../development/python-modules/pyswitchmate { };
+
   pysychonaut = callPackage ../development/python-modules/pysychonaut { };
 
   pysyncobj = callPackage ../development/python-modules/pysyncobj { };
