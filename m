From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.keeper-mlkem: init at 1.0.2
Date: Thu, 10 Dec 2026 17:36:05 +0000
Message-ID: <600436.patch.f217a1f4c410@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/f217a1f4c410bfd9fc0708e532eac1c63b6f361a
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/keeper-mlkem/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/keeper-mlkem/default.nix

diff --git a/pkgs/development/python-modules/keeper-mlkem/default.nix b/pkgs/development/python-modules/keeper-mlkem/default.nix
new file mode 100644
index 000000000000..e5b3d2b3ba42
--- /dev/null
+++ b/pkgs/development/python-modules/keeper-mlkem/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "keeper-mlkem";
+  version = "1.0.2";
+  pyproject = true;
+
+  # no public source repository
+  src = fetchPypi {
+    pname = "keeper_mlkem";
+    inherit (finalAttrs) version;
+    hash = "sha256-UvRy3yx+vK1kdwzfvBMhu0AUAJ7DL3MaP6oq/Uhw2Dc=";
+  };
+
+  build-system = [ setuptools ];
+
+  # sdist ships no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mlkem"
+    "mlkem.fastmath"
+  ];
+
+  meta = {
+    description = "Fast ML-KEM (FIPS 203) implementation with C extensions";
+    homepage = "https://pypi.org/project/keeper-mlkem/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc944de4aad4..71302b59f06f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9350,6 +9350,8 @@ self: super: with self; {
 
   keepalive = callPackage ../development/python-modules/keepalive { };
 
+  keeper-mlkem = callPackage ../development/python-modules/keeper-mlkem { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   kegtron-ble = callPackage ../development/python-modules/kegtron-ble { };
