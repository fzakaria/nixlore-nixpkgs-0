From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3.pkgs.numba: use writableTmpDirAsHomeHook
Date: Thu, 05 Feb 2026 01:24:45 +0000
Message-ID: <487095.patch.08ffb38f35a4@nixpkgs.nixlore.dev>
In-Reply-To: <487095@nixpkgs.nixlore.dev>
References: <487095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487095/commits/08ffb38f35a429db57b363abf99ee1a50f5a99fc
X-GitHub-Login: RossSmyth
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
 
