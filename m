From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.image: init at 1.5.33
Date: Fri, 15 Aug 2025 04:37:57 +0000
Message-ID: <433889.patch.b93cba9d953f@nixpkgs.nixlore.dev>
In-Reply-To: <433889@nixpkgs.nixlore.dev>
References: <433889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433889/commits/b93cba9d953f1273cfd57361b6c49b9ec66311fa
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/image/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/image/default.nix

diff --git a/pkgs/development/python-modules/image/default.nix b/pkgs/development/python-modules/image/default.nix
new file mode 100644
index 000000000000..f2b53e280dd8
--- /dev/null
+++ b/pkgs/development/python-modules/image/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pillow,
+  django,
+  six,
+}:
+
+let
+  pname = "image";
+  version = "1.5.33";
+in
+buildPythonPackage rec {
+  inherit pname version;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uqLgkXgnfapQ8i/W0dUex48ZwSaIkhy5q1gIdD8JcSY=";
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pillow
+    django
+    six
+  ];
+
+  pythonImportsCheck = [ "image" ];
+
+  meta = {
+    description = "Django application for image and video processing";
+    homepage = "https://github.com/francescortiz/image";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..8b775ec2a92c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6900,6 +6900,8 @@ self: super: with self; {
 
   ilua = callPackage ../development/python-modules/ilua { };
 
+  image = callPackage ../development/python-modules/image { };
+
   image-diff = callPackage ../development/python-modules/image-diff { };
 
   image-go-nord = callPackage ../development/python-modules/image-go-nord { };
