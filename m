From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cv2-enumerate-cameras: init at 1.2.2
Date: Wed, 03 Sep 2025 14:08:24 +0000
Message-ID: <439863.patch.5cd8d9c3b2dd@nixpkgs.nixlore.dev>
In-Reply-To: <439863@nixpkgs.nixlore.dev>
References: <439863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439863/commits/5cd8d9c3b2dd386679fc249426d6a5954179f7b4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cv2-enumerate-cameras/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/cv2-enumerate-cameras/default.nix

diff --git a/pkgs/development/python-modules/cv2-enumerate-cameras/default.nix b/pkgs/development/python-modules/cv2-enumerate-cameras/default.nix
new file mode 100644
index 000000000000..cbefe0f98994
--- /dev/null
+++ b/pkgs/development/python-modules/cv2-enumerate-cameras/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  stdenv,
+}:
+
+buildPythonPackage rec {
+  pname = "cv2_enumerate_cameras";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "lukehugh";
+    repo = "cv2_enumerate_cameras";
+    tag = "v${version}";
+    hash = "sha256-BInGgnsvRrfTaofqZzf5LawM/Lbr0vdgU/l7j/VQi1o=";
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "cv2_enumerate_cameras" ];
+
+  meta = {
+    homepage = "https://github.com/lukehugh/cv2_enumerate_cameras";
+    description = "Retrieve the connected camera's name, VID, PID, and the corresponding OpenCV index";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.qyliss ];
+    # Needs pyobjc-framework-avfoundation; not currently packaged.
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ed489ffb2e3..c7f45d4945aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3194,6 +3194,8 @@ self: super: with self; {
 
   cut-cross-entropy = callPackage ../development/python-modules/cut-cross-entropy { };
 
+  cv2-enumerate-cameras = callPackage ../development/python-modules/cv2-enumerate-cameras { };
+
   cvelib = callPackage ../development/python-modules/cvelib { };
 
   cvss = callPackage ../development/python-modules/cvss { };
