From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] tpm2-pytss: allow using EV in tests, use EV
Date: Thu, 04 Sep 2025 21:31:06 +0000
Message-ID: <440251.patch.961840196df6@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251/commits/961840196df6a1233afa74ac066bbbef28474c93
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a bug in upstream that prevented environment
variables from being used to configure FAPI for testing.

This incorporates a fix that is now in upstream but not yet
released, and then switches to using environment variables
instead of patching to configure the tests.
---
 .../python-modules/tpm2-pytss/default.nix       | 17 +++++++++++------
 .../python-modules/tpm2-pytss/fapi-config.patch | 12 ------------
 2 files changed, 11 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tpm2-pytss/fapi-config.patch

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index e8cdb0ad065a..35899915eb67 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchPypi,
   fetchpatch,
+  fetchpatch2,
   pythonOlder,
   asn1crypto,
   cffi,
@@ -35,8 +36,6 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # Fix hardcoded `fapi-config.json` configuration path
-    ./fapi-config.patch
     # libtpms (underneath swtpm) bumped the TPM revision
     # https://github.com/tpm2-software/tpm2-pytss/pull/593
     (fetchpatch {
@@ -49,6 +48,12 @@ buildPythonPackage rec {
       url = "https://github.com/tpm2-software/tpm2-pytss/commit/6ab4c74e6fb3da7cd38e97c1f8e92532312f8439.patch";
       hash = "sha256-01Qe4qpD2IINc5Z120iVdPitiLBwdr8KNBjLFnGgE7E=";
     })
+    # Properly restore environment variables upon exit from
+    # FAPIConfig context. Accepted into upstream, not yet released.
+    (fetchpatch2 {
+      url = "https://github.com/tpm2-software/tpm2-pytss/commit/afdee627d0639eb05711a2191f2f76e460793da9.patch?full_index=1";
+      hash = "sha256-Y6drcBg4gnbSvnCGw69b42Q/QfLI3u56BGRUEkpdB0M=";
+    })
   ]
   ++ lib.optionals isCross [
     # pytss will regenerate files from headers of tpm2-tss.
@@ -63,10 +68,6 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    sed -i "s#@TPM2_TSS@#${tpm2-tss.out}#" src/tpm2_pytss/FAPI.py
-  '';
-
   # Hardening has to be disabled
   # due to pycparsing handling it poorly.
   # See https://github.com/NixOS/nixpkgs/issues/252023
@@ -95,6 +96,10 @@ buildPythonPackage rec {
     swtpm
   ];
 
+  preCheck = ''
+    export TSS2_FAPICONF=${tpm2-tss.out}/etc/tpm2-tss/fapi-config-test.json
+  '';
+
   pythonImportsCheck = [ "tpm2_pytss" ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/tpm2-pytss/fapi-config.patch b/pkgs/development/python-modules/tpm2-pytss/fapi-config.patch
deleted file mode 100644
index f6245ef30467..000000000000
--- a/pkgs/development/python-modules/tpm2-pytss/fapi-config.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/tpm2_pytss/FAPI.py b/src/tpm2_pytss/FAPI.py
-index 916eda6..1afba3f 100644
---- a/src/tpm2_pytss/FAPI.py
-+++ b/src/tpm2_pytss/FAPI.py
-@@ -23,6 +23,7 @@ logger = logging.getLogger(__name__)
- 
- FAPI_CONFIG_ENV = "TSS2_FAPICONF"
- FAPI_CONFIG_PATHS = [
-+    "@TPM2_TSS@/etc/tpm2-tss/fapi-config.json",
-     "/etc/tpm2-tss/fapi-config.json",
-     "/usr/local/etc/tpm2-tss/fapi-config.json",
- ]
