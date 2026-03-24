From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] {python3Packages.,}com2ann: init at 0.3.0
Date: Tue, 24 Mar 2026 17:05:52 +0000
Message-ID: <503101.patch.3bbb2e8ef225@nixpkgs.nixlore.dev>
In-Reply-To: <503101@nixpkgs.nixlore.dev>
References: <503101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503101/commits/3bbb2e8ef2255120830eb753e674b3be2840f67f
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/com2ann/package.nix           |  3 ++
 .../python-modules/com2ann/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/com2ann/package.nix
 create mode 100644 pkgs/development/python-modules/com2ann/default.nix

diff --git a/pkgs/by-name/co/com2ann/package.nix b/pkgs/by-name/co/com2ann/package.nix
new file mode 100644
index 000000000000..9ae6956b6d34
--- /dev/null
+++ b/pkgs/by-name/co/com2ann/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.com2ann
diff --git a/pkgs/development/python-modules/com2ann/default.nix b/pkgs/development/python-modules/com2ann/default.nix
new file mode 100644
index 000000000000..0ddb8726e539
--- /dev/null
+++ b/pkgs/development/python-modules/com2ann/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "com2ann";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ilevkivskyi";
+    repo = "com2ann";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f84IXuA6d9TPBWUyxxr4NYjf7a5MUKbY59ne3K2Yx1s=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "com2ann" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for translation type comments to type annotations in Python";
+    homepage = "https://github.com/ilevkivskyi/com2ann";
+    license = lib.licenses.mit;
+    mainProgram = "com2ann";
+    maintainers = with lib.maintainers; [ winter ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bffdd977ba0f..3cccaf06848c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3068,6 +3068,8 @@ self: super: with self; {
 
   columnize = callPackage ../development/python-modules/columnize { };
 
+  com2ann = callPackage ../development/python-modules/com2ann { };
+
   comet-ml = callPackage ../development/python-modules/comet-ml { };
 
   cometblue-lite = callPackage ../development/python-modules/cometblue-lite { };
