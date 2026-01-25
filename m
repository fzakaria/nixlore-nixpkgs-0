From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3.pkgs.numba: use writableTmpDirAsHomeHook
Date: Sun, 25 Jan 2026 11:42:57 +0000
Message-ID: <483617.patch.00fc1af1e940@nixpkgs.nixlore.dev>
In-Reply-To: <483617@nixpkgs.nixlore.dev>
References: <483617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483617/commits/00fc1af1e940129d5e4a0c0a543df2a790d22b27
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numba/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index cb85f56a40f4..1511aad23cab 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -12,6 +12,7 @@
   writers,
   numba,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 
   config,
 
@@ -86,11 +87,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
+  # https://github.com/NixOS/nixpkgs/issues/255262
   preCheck = ''
-    export HOME="$(mktemp -d)"
-    # https://github.com/NixOS/nixpkgs/issues/255262
     cd $out
   '';
 
