From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libxc: init at 7.0.0
Date: Wed, 17 Dec 2025 09:02:35 +0000
Message-ID: <471599.patch.ed9857820a18@nixpkgs.nixlore.dev>
In-Reply-To: <471599@nixpkgs.nixlore.dev>
References: <471599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471599/commits/ed9857820a180eaea08886ea65395b8fce4e4842
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxc/python.nix   | 34 ++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix |  4 ++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/li/libxc/python.nix

diff --git a/pkgs/by-name/li/libxc/python.nix b/pkgs/by-name/li/libxc/python.nix
new file mode 100644
index 000000000000..86d9fb4aaace
--- /dev/null
+++ b/pkgs/by-name/li/libxc/python.nix
@@ -0,0 +1,34 @@
+{
+  buildPythonPackage,
+  lib,
+  libxc,
+  setuptools,
+  cmake,
+  numpy,
+}:
+
+buildPythonPackage {
+  inherit (libxc)
+    pname
+    version
+    src
+    patches
+    meta
+    nativeBuildInputs
+    ;
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    cmake
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [ "pylibxc" ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9649073b073..81af92b20483 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8655,6 +8655,10 @@ self: super: with self; {
 
   libvirt = callPackage ../development/python-modules/libvirt { inherit (pkgs) libvirt; };
 
+  libxc = callPackage ../by-name/li/libxc/python.nix {
+    libxc = pkgs.libxc_7;
+  };
+
   libxml2 =
     (toPythonModule (
       pkgs.libxml2.override {
