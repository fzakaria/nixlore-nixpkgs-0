From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyhanko-cli: fix tests on darwin
Date: Tue, 01 Dec 2026 12:02:01 +0000
Message-ID: <596078.patch.5bf3c466678b@nixpkgs.nixlore.dev>
In-Reply-To: <596078@nixpkgs.nixlore.dev>
References: <596078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596078/commits/5bf3c466678bebeea3644ac3f45a2a1e8972b4a9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/py/pyhanko-cli/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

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
