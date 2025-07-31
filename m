From: "Austin Butler" <austin@butler.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.snapshot-restore-py: init at 1.0.0
Date: Thu, 31 Jul 2025 20:34:25 +0000
Message-ID: <429949.patch.e1d41aa50377@nixpkgs.nixlore.dev>
In-Reply-To: <429949@nixpkgs.nixlore.dev>
References: <429949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429949/commits/e1d41aa50377449a6c521388d65f9ad8b4750e14
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snapshot-restore-py/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/snapshot-restore-py/default.nix

diff --git a/pkgs/development/python-modules/snapshot-restore-py/default.nix b/pkgs/development/python-modules/snapshot-restore-py/default.nix
new file mode 100644
index 000000000000..bb478bc8d11c
--- /dev/null
+++ b/pkgs/development/python-modules/snapshot-restore-py/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  isPy27,
+  pytestCheckHook,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "snapshot-restore-py";
+  version = "1.0.0";
+  pyproject = true;
+
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "snapshot-restore-py";
+    tag = "v${version}";
+    hash = "sha256-sixVSQcEqLTUrKxYAM13gzqttWnbXPMII0V/gtXM1IE=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "snapshot_restore_py" ];
+
+  meta = {
+    description = "Snapshot Restore for Python library which can be used for registering runtime hooks in Snapstart enabled Python Lambda functions";
+    homepage = "https://github.com/aws/snapshot-restore-py";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ austinbutler ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2110427df73..d6f0da38edec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16687,6 +16687,8 @@ self: super: with self; {
 
   snappy-manifolds = callPackage ../development/python-modules/snappy-manifolds { };
 
+  snapshot-restore-py = callPackage ../development/python-modules/snapshot-restore-py { };
+
   snapshottest = callPackage ../development/python-modules/snapshottest { };
 
   snaptime = callPackage ../development/python-modules/snaptime { };
