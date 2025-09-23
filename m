From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tektoncd-cli: use writableTmpDirAsHomeHook
Date: Tue, 23 Sep 2025 15:16:46 +0000
Message-ID: <445561.patch.571b4f0a5da8@nixpkgs.nixlore.dev>
In-Reply-To: <445561@nixpkgs.nixlore.dev>
References: <445561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445561/commits/571b4f0a5da841bf71eba5e95861caea48eb04cd
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tektoncd-cli/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tektoncd-cli/package.nix b/pkgs/by-name/te/tektoncd-cli/package.nix
index dfe485268225..4c23c892717c 100644
--- a/pkgs/by-name/te/tektoncd-cli/package.nix
+++ b/pkgs/by-name/te/tektoncd-cli/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   installShellFiles,
 
+  writableTmpDirAsHomeHook,
+
   stdenv,
   buildPackages,
 }:
@@ -31,10 +33,11 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/tkn" ];
 
-  preCheck = ''
-    # some tests try to write to the home dir
-    export HOME="$TMPDIR"
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
 
+  preCheck = ''
     # run all tests
     unset subPackages
 
