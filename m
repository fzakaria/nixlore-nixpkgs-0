From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.horimote: init at 0.4.1
Date: Mon, 25 Aug 2025 02:44:13 +0000
Message-ID: <436650.patch.87d45a7383af@nixpkgs.nixlore.dev>
In-Reply-To: <436650@nixpkgs.nixlore.dev>
References: <436650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436650/commits/87d45a7383af79b707d576c288d8c5f5f9862972
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/horimote/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/horimote/default.nix

diff --git a/pkgs/development/python-modules/horimote/default.nix b/pkgs/development/python-modules/horimote/default.nix
new file mode 100644
index 000000000000..17926647ab23
--- /dev/null
+++ b/pkgs/development/python-modules/horimote/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "horimote";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "benleb";
+    repo = "horimote";
+    tag = "v${version}";
+    hash = "sha256-rEtE0Z/PV/n9pz2mLbHeREv/sl4SexTSOq2yx4LDnAo=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "horimote" ];
+
+  meta = {
+    description = "Async API wrapper for Samsung's set-top boxes SMT-G7400 and SMT-G7401";
+    homepage = "https://github.com/benleb/horimote";
+    changelog = "https://github.com/benleb/horimote/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e8e93b25913..6ff024b06d8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6654,6 +6654,8 @@ self: super: with self; {
 
   hopcroftkarp = callPackage ../development/python-modules/hopcroftkarp { };
 
+  horimote = callPackage ../development/python-modules/horimote { };
+
   horizon-eda = callPackage ../development/python-modules/horizon-eda { inherit (pkgs) horizon-eda; };
 
   housekeeping = callPackage ../development/python-modules/housekeeping { };
