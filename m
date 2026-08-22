From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-export: enable tests
Date: Sat, 22 Aug 2026 07:27:32 +0000
Message-ID: <555311.patch.7a10920939c4@nixpkgs.nixlore.dev>
In-Reply-To: <555311@nixpkgs.nixlore.dev>
References: <555311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555311/commits/7a10920939c4b75a673fa02b2256a9822948ea99
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-export/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
index 721106fa5f67..0108672da84a 100644
--- a/pkgs/by-name/si/signal-export/package.nix
+++ b/pkgs/by-name/si/signal-export/package.nix
@@ -3,6 +3,7 @@
   python3,
   fetchPypi,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -30,6 +31,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     sqlcipher3-wheels
   ];
 
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+    # tests/test_overwrite.py asserts that Path.home() exists
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "sigexport" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
