From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.lib3mf: init at 2.4.1.post1
Date: Wed, 13 Aug 2025 00:57:28 +0000
Message-ID: <433247.patch.e639fdfb9b45@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247/commits/e639fdfb9b45123ce2951c1467a9d299e476f978
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lib3mf/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/lib3mf/default.nix

diff --git a/pkgs/development/python-modules/lib3mf/default.nix b/pkgs/development/python-modules/lib3mf/default.nix
new file mode 100644
index 000000000000..a009add7ae95
--- /dev/null
+++ b/pkgs/development/python-modules/lib3mf/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+}:
+
+let
+  version = "2.4.1.post1";
+  soext = stdenv.hostPlatform.extensions.sharedLibrary;
+  lib3mf-lib = pkgs.lib3mf;
+in
+buildPythonPackage {
+  pname = "lib3mf";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "3MFConsortium";
+    repo = "lib3mf_python";
+    rev = "v${version}";
+    hash = "sha256-2rj/dk4fpld9+EBI9fmYY5LLiuwoAGmMU8ar0f5Zwd8=";
+  };
+
+  build-system = [ setuptools ];
+
+  postPatch = ''
+    echo "include lib3mf/lib3mf${soext}" > MANIFEST.in
+  '';
+
+  pythonImportsCheck = [ "lib3mf" ];
+
+  prePatch = ''
+    rm lib3mf/lib3mf.{dll,dylib,so}
+    cp -L ${lib.getLib lib3mf-lib}/lib/lib3mf${soext} lib3mf/
+  '';
+
+  meta = {
+    broken = (lib.versions.majorMinor version) != (lib.versions.majorMinor lib3mf-lib.version);
+    description = "Python bindings to lib3mf";
+    homepage = "https://github.com/3MFConsortium/lib3mf_python";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tnytown ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3332c2b9fc2f..dbfa2a84d9a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8489,6 +8489,8 @@ self: super: with self; {
 
   lhapdf = toPythonModule (pkgs.lhapdf.override { python3 = python; });
 
+  lib3mf = callPackage ../development/python-modules/lib3mf { };
+
   lib4package = callPackage ../development/python-modules/lib4package { };
 
   lib4sbom = callPackage ../development/python-modules/lib4sbom { };
