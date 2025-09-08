From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.netaddr: fix static build
Date: Mon, 08 Sep 2025 00:21:48 +0000
Message-ID: <441076.patch.dcb9d2286d5a@nixpkgs.nixlore.dev>
In-Reply-To: <441076@nixpkgs.nixlore.dev>
References: <441076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441076/commits/dcb9d2286d5aac860f4067b5e11573a0a46c1c6f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netaddr/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/netaddr/default.nix b/pkgs/development/python-modules/netaddr/default.nix
index 0a9c8457e96d..3d9f96b1c4cd 100644
--- a/pkgs/development/python-modules/netaddr/default.nix
+++ b/pkgs/development/python-modules/netaddr/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
@@ -19,6 +20,18 @@ buildPythonPackage rec {
     hash = "sha256-XDw9mJW1Ubdjd5un23oDSH3B+OOzha+BmvNBrp725Io=";
   };
 
+  # Test suite uses internal packaging._musllinux module to detect libc flavor. The module assumes
+  # the python executable is dynamically linked - it then attempts to parse linked library name to
+  # detect musl. It won't work on a static build.
+  postPatch =
+    if (stdenv.targetPlatform.isMusl && stdenv.targetPlatform.isStatic) then
+      ''
+        substituteInPlace netaddr/tests/__init__.py \
+          --replace-fail "IS_MUSL = _get_musl_version(sys.executable) is not None" "IS_MUSL = True"
+      ''
+    else
+      null;
+
   nativeBuildInputs = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
