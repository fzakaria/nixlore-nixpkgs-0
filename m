From: =?utf-8?q?J=C3=B6rg_Thalheim?= <jorg@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: fix byte-code never being loaded
Date: Fri, 21 Aug 2026 13:34:49 +0000
Message-ID: <555065.patch.d8946735228e@nixpkgs.nixlore.dev>
In-Reply-To: <555065@nixpkgs.nixlore.dev>
References: <555065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555065/commits/d8946735228edbc9132b97d4a1c5106b34042a3a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postInstall compiled with -OO (*.opt-2.pyc), but the wrappers run python
without -O, so python looks for plain *.pyc and recompiled ~500 modules
on every invocation. `gcloud version` is ~3x faster with plain .pyc.

Add an installCheck so compileall and CLOUDSDK_PYTHON_ARGS stay in sync.
---
 pkgs/by-name/go/google-cloud-sdk/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
index 4f33bcad4ae5..f426bb0e7643 100644
--- a/pkgs/by-name/go/google-cloud-sdk/package.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/package.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     # create cached byte-code at build time, see https://docs.python.org/3/library/compileall.html
+    # must match the optimization level in CLOUDSDK_PYTHON_ARGS, otherwise python ignores the .pyc files
     # the excluded files contain python 2 syntax that fails to compile with python 3
     find $out/google-cloud-sdk -name "*.py" \
       -not -path "*/lib/third_party/yaml/scanner.py" \
@@ -180,7 +181,7 @@ stdenv.mkDerivation rec {
       -not -path "*/lib/third_party/fancy_urllib/__init__.py" \
       -not -path "*/oauth2client/_pkce.py" \
       -not -path "*/ext-runtime/nodejs/test/runtime_test.py" \
-      -exec ${pythonEnv}/bin/python -OO -m compileall {} +
+      -exec ${pythonEnv}/bin/python -m compileall {} +
   '';
 
   doInstallCheck = true;
@@ -195,6 +196,9 @@ stdenv.mkDerivation rec {
     $out/bin/gcloud kms asymmetric-sign --help > /dev/null
     PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=upb $out/bin/gcloud kms asymmetric-sign --help > /dev/null
     $out/bin/gsutil version | grep -w "$(cat platform/gsutil/VERSION)"
+    # byte-code must exist at the path python looks up with the wrapper's CLOUDSDK_PYTHON_ARGS
+    ${pythonEnv}/bin/python -S -B -c 'import importlib.util, os, sys; sys.exit(not os.path.exists(importlib.util.cache_from_source(sys.argv[1])))' \
+      $out/google-cloud-sdk/lib/gcloud.py
   '';
 
   # Replace all vendored copies of CA bundle with the one used by Nixpkgs.
