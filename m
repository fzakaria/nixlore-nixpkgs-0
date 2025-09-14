From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jpegiptc: init at 1.5
Date: Sun, 14 Sep 2025 08:02:51 +0000
Message-ID: <442841.patch.a1a7f6ed6ed8@nixpkgs.nixlore.dev>
In-Reply-To: <442841@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841/commits/a1a7f6ed6ed89fd45bc1276c839f734ac0cee3f8
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jpegiptc/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/jpegiptc/default.nix

diff --git a/pkgs/development/python-modules/jpegiptc/default.nix b/pkgs/development/python-modules/jpegiptc/default.nix
new file mode 100644
index 000000000000..64774ac2fa3a
--- /dev/null
+++ b/pkgs/development/python-modules/jpegiptc/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  setuptools,
+  buildPythonPackage,
+}:
+buildPythonPackage rec {
+  pname = "jpegiptc";
+  version = "1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gdegoulet";
+    repo = "JpegIPTC";
+    tag = "v${version}";
+    hash = "sha256-5yWDDF0JFGY3JxvvyHj7bLGjwo/tJM2ZqN0AmSQdZjs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  # tests do not use pytest but some self written scripts
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "JpegIPTC"
+  ];
+
+  meta = {
+    description = "Extract APP13 (iptc data) from image and raw copy APP13 to another image";
+    homepage = "https://github.com/gdegoulet/JpegIPTC";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3c74406a29f..dd31836c8efd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7529,6 +7529,8 @@ self: super: with self; {
 
   joserfc = callPackage ../development/python-modules/joserfc { };
 
+  jpegiptc = callPackage ../development/python-modules/jpegiptc { };
+
   jplephem = callPackage ../development/python-modules/jplephem { };
 
   jproperties = callPackage ../development/python-modules/jproperties { };
