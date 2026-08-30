From: "wishfort36" <42300264+wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.liboqs-python: init at 0.16.0
Date: Sun, 30 Aug 2026 02:23:03 +0000
Message-ID: <557884.patch.10e60e873a3a@nixpkgs.nixlore.dev>
In-Reply-To: <557884@nixpkgs.nixlore.dev>
References: <557884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557884/commits/10e60e873a3abe5044e78e0f86a523d1de2e2b96
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/liboqs-python/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/liboqs-python/default.nix

diff --git a/pkgs/development/python-modules/liboqs-python/default.nix b/pkgs/development/python-modules/liboqs-python/default.nix
new file mode 100644
index 000000000000..659109892626
--- /dev/null
+++ b/pkgs/development/python-modules/liboqs-python/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  liboqs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Python dependencies
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "liboqs-python";
+  version = "0.16.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open-quantum-safe";
+    repo = "liboqs-python";
+    rev = finalAttrs.version;
+    hash = "sha256-P3zlHQK0s3urvWy/tPJ2wZLDzvn79gFjBLg2PcnoNeU=";
+  };
+
+  postPatch = ''
+    substituteInPlace oqs/oqs.py --replace-fail \
+        'oqs_install_dir = home_dir / "_oqs"' \
+        'oqs_install_dir = Path("${liboqs}")'
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  runtimeDependencies = [
+    liboqs
+  ];
+
+  pythonImportsCheck = [
+    "oqs"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python 3 bindings for liboqs";
+    homepage = "https://github.com/open-quantum-safe/liboqs-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wishfort36 ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0843d5f1d86..c96a003b2d98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9634,6 +9634,8 @@ self: super: with self; {
     }
   );
 
+  liboqs-python = callPackage ../development/python-modules/liboqs-python { };
+
   libparse-python = callPackage ../development/python-modules/libparse-python/package.nix { };
 
   libpass = callPackage ../development/python-modules/libpass { };
