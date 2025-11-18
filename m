From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-client: drop
Date: Tue, 18 Nov 2025 10:04:54 +0000
Message-ID: <462851.patch.165fda1fa6d3@nixpkgs.nixlore.dev>
In-Reply-To: <462851@nixpkgs.nixlore.dev>
References: <462851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462851/commits/165fda1fa6d31b2cbc235fddf08b5e24b6e4fdbf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../proton-client/0001-OpenSSL-path-fix.patch | 41 ------------
 .../python-modules/proton-client/default.nix  | 64 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 107 deletions(-)
 delete mode 100644 pkgs/development/python-modules/proton-client/0001-OpenSSL-path-fix.patch
 delete mode 100644 pkgs/development/python-modules/proton-client/default.nix

diff --git a/pkgs/development/python-modules/proton-client/0001-OpenSSL-path-fix.patch b/pkgs/development/python-modules/proton-client/0001-OpenSSL-path-fix.patch
deleted file mode 100644
index 7e97b2da5d3f..000000000000
--- a/pkgs/development/python-modules/proton-client/0001-OpenSSL-path-fix.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 48da17d61e38657dfb10f2ac642fd3e6a45ee607 Mon Sep 17 00:00:00 2001
-From: "P. R. d. O" <d.ol.rod@tutanota.com>
-Date: Wed, 27 Apr 2022 14:29:53 -0600
-Subject: [PATCH] OpenSSL path fix
-
----
- proton/srp/_ctsrp.py | 12 ++----------
- 1 file changed, 2 insertions(+), 10 deletions(-)
-
-diff --git a/proton/srp/_ctsrp.py b/proton/srp/_ctsrp.py
-index e19f184..af359c5 100644
---- a/proton/srp/_ctsrp.py
-+++ b/proton/srp/_ctsrp.py
-@@ -24,22 +24,14 @@ from .util import PM_VERSION, SRP_LEN_BYTES, SALT_LEN_BYTES, hash_password
- dlls = list()
- 
- platform = sys.platform
--if platform == 'darwin':
--    dlls.append(ctypes.cdll.LoadLibrary('libssl.dylib'))
--elif 'win' in platform:
-+if 'win' in platform:
-     for d in ('libeay32.dll', 'libssl32.dll', 'ssleay32.dll'):
-         try:
-             dlls.append(ctypes.cdll.LoadLibrary(d))
-         except Exception:
-             pass
- else:
--    try:
--        dlls.append(ctypes.cdll.LoadLibrary('libssl.so.10'))
--    except OSError:
--        try:
--            dlls.append(ctypes.cdll.LoadLibrary('libssl.so.1.0.0'))
--        except OSError:
--            dlls.append(ctypes.cdll.LoadLibrary('libssl.so'))
-+    dlls.append(ctypes.cdll.LoadLibrary('@openssl@/lib/libssl@ext@'))
- 
- 
- class BIGNUM_Struct(ctypes.Structure):
--- 
-2.35.1
-
diff --git a/pkgs/development/python-modules/proton-client/default.nix b/pkgs/development/python-modules/proton-client/default.nix
deleted file mode 100644
index 9db10662aa28..000000000000
--- a/pkgs/development/python-modules/proton-client/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  replaceVars,
-  bcrypt,
-  pyopenssl,
-  python-gnupg,
-  pytestCheckHook,
-  requests,
-  openssl,
-}:
-
-buildPythonPackage rec {
-  pname = "proton-client";
-  version = "0.7.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ProtonMail";
-    repo = "proton-python-client";
-    rev = version;
-    hash = "sha256-mhPq9O/LCu3+E1jKlaJmrI8dxbA9BIwlc34qGwoxi5g=";
-  };
-
-  propagatedBuildInputs = [
-    bcrypt
-    pyopenssl
-    python-gnupg
-    requests
-  ];
-
-  buildInputs = [ openssl ];
-
-  patches = [
-    # Patches library by fixing the openssl path
-    (replaceVars ./0001-OpenSSL-path-fix.patch {
-      openssl = openssl.out;
-      ext = stdenv.hostPlatform.extensions.sharedLibrary;
-    })
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    #ValueError: Invalid modulus
-    "test_modulus_verification"
-    # bcrypt 5.0 rejects test fixture password longer than 72 bytes
-    "test_compute_v"
-    "test_generate_v"
-    "test_srp"
-  ];
-
-  pythonImportsCheck = [ "proton" ];
-
-  meta = {
-    description = "Python Proton client module";
-    homepage = "https://github.com/ProtonMail/proton-python-client";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 452c3206f8ed..3bde8e517c95 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -525,6 +525,7 @@ mapAliases {
   primer3 = primer3-py; # Added 2026-08-13
   prometheus_client = throw "'prometheus_client' has been renamed to/replaced by 'prometheus-client'"; # Converted to throw 2025-10-29
   prompt_toolkit = throw "'prompt_toolkit' has been renamed to/replaced by 'prompt-toolkit'"; # Converted to throw 2025-10-29
+  proton-client = throw "'proton-client' has been removed, as upstream is gone and nothing in Nixpkgs uses it"; # Added 2026-10-23
   protonup = throw "'protonup' has been renamed to/replaced by 'protonup-ng'"; # Converted to throw 2025-10-29
   protonvpn-nm-lib = throw "protonvpn-nm-lib source code was removed from upstream"; # Added 2025-10-16
   proxy_tools = throw "'proxy_tools' has been renamed to/replaced by 'proxy-tools'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f208631ba376..5ef2b49fb7e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14197,8 +14197,6 @@ self: super: with self; {
 
   protoletariat = callPackage ../development/python-modules/protoletariat { };
 
-  proton-client = callPackage ../development/python-modules/proton-client { };
-
   proton-core = callPackage ../development/python-modules/proton-core { };
 
   proton-keyring-linux = callPackage ../development/python-modules/proton-keyring-linux { };
