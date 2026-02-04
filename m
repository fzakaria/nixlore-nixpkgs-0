From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fspath: init at 20230629
Date: Wed, 04 Feb 2026 00:42:59 +0000
Message-ID: <486778.patch.ce9129b9d7a1@nixpkgs.nixlore.dev>
In-Reply-To: <486778@nixpkgs.nixlore.dev>
References: <486778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486778/commits/ce9129b9d7a106e4018ef22c8f7f3e62c8db125f
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fspath/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/fspath/default.nix

diff --git a/pkgs/development/python-modules/fspath/default.nix b/pkgs/development/python-modules/fspath/default.nix
new file mode 100644
index 000000000000..ba113cea68c9
--- /dev/null
+++ b/pkgs/development/python-modules/fspath/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fspath";
+  version = "20230629";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "return42";
+    repo = "fspath";
+    tag = finalAttrs.version;
+    hash = "sha256-OtJ6PODEYEiUnJriTAKTThSsEtiF7sjMFEu7wFqRR54=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    six
+  ];
+
+  pythonImportsCheck = [ "fspath" ];
+
+  meta = {
+    description = "Handling path names and executables more comfortable";
+    homepage = "https://github.com/return42/fspath";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ skohtv ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87656818e948..03aa206edc69 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5851,6 +5851,8 @@ self: super: with self; {
 
   fslpy = callPackage ../development/python-modules/fslpy { };
 
+  fspath = callPackage ../development/python-modules/fspath { };
+
   fsspec = callPackage ../development/python-modules/fsspec { };
 
   fsspec-xrootd = callPackage ../development/python-modules/fsspec-xrootd { };
