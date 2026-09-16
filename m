From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycec: provide libcec Python bindings
Date: Wed, 16 Sep 2026 23:35:03 +0000
Message-ID: <564051.patch.3cf5fb55f7c8@nixpkgs.nixlore.dev>
In-Reply-To: <564051@nixpkgs.nixlore.dev>
References: <564051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564051/commits/3cf5fb55f7c85e52769937ea6876d6af1eb1c41a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcec/package.nix                | 7 ++++++-
 pkgs/development/python-modules/pycec/default.nix | 5 ++++-
 pkgs/top-level/python-packages.nix                | 7 +++++++
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcec/package.nix b/pkgs/by-name/li/libcec/package.nix
index bc0c3d292115..a31b9b1c2a60 100644
--- a/pkgs/by-name/li/libcec/package.nix
+++ b/pkgs/by-name/li/libcec/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  pythonSupport ? false,
+  python3,
+  swig,
   udev,
   libcec_platform,
   withLibraspberrypi ? false,
@@ -29,10 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     cmake
-  ];
+  ]
+  ++ lib.optional pythonSupport swig;
   buildInputs = [
     libcec_platform
   ]
+  ++ lib.optional pythonSupport python3
   ++ lib.optional stdenv.hostPlatform.isLinux udev
   ++ lib.optional withLibraspberrypi libraspberrypi;
 
diff --git a/pkgs/development/python-modules/pycec/default.nix b/pkgs/development/python-modules/pycec/default.nix
index ab78c9908eac..d2702b1628c1 100644
--- a/pkgs/development/python-modules/pycec/default.nix
+++ b/pkgs/development/python-modules/pycec/default.nix
@@ -30,7 +30,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonImportsCheck = [ "pycec" ];
+  pythonImportsCheck = [
+    "cec"
+    "pycec"
+  ];
 
   meta = {
     description = "Python modules to access HDMI CEC devices";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1422960c85c9..762bd5bae388 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9588,6 +9588,13 @@ self: super: with self; {
     )
   ) { };
 
+  libcec = toPythonModule (
+    pkgs.libcec.override {
+      python3 = python;
+      pythonSupport = true;
+    }
+  );
+
   libcloud = callPackage ../development/python-modules/libcloud { };
 
   libcomps = lib.pipe pkgs.libcomps [
