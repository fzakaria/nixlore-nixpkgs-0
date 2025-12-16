From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.haishoku: init at 1.1.8
Date: Tue, 16 Dec 2025 13:31:13 +0000
Message-ID: <471345.patch.42a81c502e71@nixpkgs.nixlore.dev>
In-Reply-To: <471345@nixpkgs.nixlore.dev>
References: <471345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471345/commits/42a81c502e719f4da03e906d2c90146cc081d0b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37db893943ff3c21a3f2787284bd5de259cf0e89)
---
 .../python-modules/haishoku/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/haishoku/default.nix

diff --git a/pkgs/development/python-modules/haishoku/default.nix b/pkgs/development/python-modules/haishoku/default.nix
new file mode 100644
index 000000000000..d8f066185a25
--- /dev/null
+++ b/pkgs/development/python-modules/haishoku/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nix-update-script,
+
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "haishoku";
+  version = "1.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LanceGin";
+    repo = "haishoku";
+    tag = "v${version}";
+    hash = "sha256-LSoZopCaM5vbknGS9gG13OZIgghgqJvPtktUkBCH04Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pillow ];
+
+  # no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "haishoku" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Development tool for grabbing the dominant color or representative color palette from an image";
+    homepage = "https://github.com/LanceGin/haishoku";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e10a1bf1ccdc..1bf605178902 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6606,6 +6606,8 @@ self: super: with self; {
 
   hacking = callPackage ../development/python-modules/hacking { };
 
+  haishoku = callPackage ../development/python-modules/haishoku { };
+
   hakuin = callPackage ../development/python-modules/hakuin { };
 
   halide =
