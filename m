From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 11:11:47 +0000
Message-ID: <596021.c7309302285@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#issuecomment-7309302285
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zim`, `simpful` and `matplotlib-venn` fail because they start macOS GUI code (AppKit) during the build or tests, which aborts in the sandbox (`required built-in appearance SystemAppearance not found`).

pyhanko fails for a different reason: oscrypto reads the macOS system trust store through the Security framework, which the sandbox blocks.

The diff below fixes it, plus `pyhanko-cli` (same cause) and `maigret` (needs local networking for its tests), whose failures only showed up once pyhanko built.

Darwin fixes for pyhanko, pyhanko-cli and maigret (tested on aarch64-darwin)
```diff
diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index 4eef947972b0..32ac0a211760 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -110,6 +110,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_asyncio_progressbar_executor"
   ];
 
+  # tests start local HTTP servers
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "maigret" ];
 
   meta = {
diff --git a/pkgs/by-name/py/pyhanko-cli/package.nix b/pkgs/by-name/py/pyhanko-cli/package.nix
index 5150a1b43180..b8cb6fd7b382 100644
--- a/pkgs/by-name/py/pyhanko-cli/package.nix
+++ b/pkgs/by-name/py/pyhanko-cli/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3Packages,
   versionCheckHook,
@@ -57,6 +58,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     aiohttp
   ]);
 
+  # oscrypto reads the macOS system trust store through the Security framework,
+  # which fails in the sandbox; like the Linux sandbox, use no system roots
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cat > conftest.py <<EOF
+    import oscrypto.trust_list
+    oscrypto.trust_list.extract_from_system = lambda *args, **kwargs: []
+    EOF
+  '';
+
   disabledTestPaths = [
     # ImportError: cannot import name 'SOFTHSM' from 'test_utils.signing_commons'
     "tests/test_cli_signing_pkcs11.py"
diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 66f5f8d3c7b8..9a9622dae3c8 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pyprojectVersionPatchHook,
+  stdenv,
 
   # build-system
   setuptools,
@@ -132,6 +133,15 @@ buildPythonPackage (finalAttrs: {
     "test_ts_fetch_requests"
   ];
 
+  # oscrypto reads the macOS system trust store through the Security framework,
+  # which fails in the sandbox; like the Linux sandbox, use no system roots
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cat > conftest.py <<EOF
+    import oscrypto.trust_list
+    oscrypto.trust_list.extract_from_system = lambda *args, **kwargs: []
+    EOF
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "pyhanko" ];
```
