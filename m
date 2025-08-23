From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.beewi-smartclim: init at 0.0.10
Date: Sat, 23 Aug 2025 06:44:52 +0000
Message-ID: <436094.patch.8f4f6cbc7d45@nixpkgs.nixlore.dev>
In-Reply-To: <436094@nixpkgs.nixlore.dev>
References: <436094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436094/commits/8f4f6cbc7d45a305f7cb6f5d44573773fd2ff05d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beewi-smartclim/default.nix               | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/beewi-smartclim/default.nix

diff --git a/pkgs/development/python-modules/beewi-smartclim/default.nix b/pkgs/development/python-modules/beewi-smartclim/default.nix
new file mode 100644
index 000000000000..083894116408
--- /dev/null
+++ b/pkgs/development/python-modules/beewi-smartclim/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  btlewrap,
+  bluepy,
+}:
+
+buildPythonPackage rec {
+  pname = "beewi-smartclim";
+  version = "0.0.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "alemuro";
+    repo = "beewi_smartclim";
+    tag = version;
+    hash = "sha256-xdr545Q4DFhup2BCMZZ1WYWgt97qT6oipIHWcsp90+A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    btlewrap
+    bluepy
+  ];
+
+  # No tests available
+  doCheck = false;
+
+  pythonImportsCheck = [ "beewi_smartclim" ];
+
+  meta = {
+    description = "Library to read data from BeeWi SmartClim sensor using Bluetooth LE";
+    homepage = "https://github.com/alemuro/beewi_smartclim";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 188a8e13cfbc..fcae6d76cb26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1803,6 +1803,8 @@ self: super: with self; {
 
   beetcamp = callPackage ../development/python-modules/beetcamp { };
 
+  beewi-smartclim = callPackage ../development/python-modules/beewi-smartclim { };
+
   before-after = callPackage ../development/python-modules/before-after { };
 
   behave = callPackage ../development/python-modules/behave { };
