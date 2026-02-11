From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfsutils: modernize
Date: Wed, 11 Feb 2026 14:31:24 +0000
Message-ID: <489429.patch.aa5281f89b04@nixpkgs.nixlore.dev>
In-Reply-To: <489429@nixpkgs.nixlore.dev>
References: <489429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489429/commits/aa5281f89b0494a3baae3598a6ec0040faa89e77
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/hf/hfsutils/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
index ad5abaf72f3f..9604a28eef76 100644
--- a/pkgs/by-name/hf/hfsutils/package.nix
+++ b/pkgs/by-name/hf/hfsutils/package.nix
@@ -5,9 +5,10 @@
   fetchDebianPatch,
   testers,
   autoreconfHook,
-  bash,
+  bashNonInteractive,
   tcl,
   tk,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -75,14 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    bash # allow /bin/sh shebang in hfs to get patched during fixupPhase
+    bashNonInteractive # allow /bin/sh shebang in hfs to get patched during fixupPhase
     tcl
     tk
   ];
 
   configureFlags = [
-    (lib.strings.withFeatureAs true "tcl" "${tcl}")
-    (lib.strings.withFeatureAs true "tk" "${tk}")
+    (lib.strings.withFeatureAs true "tcl" tcl)
+    (lib.strings.withFeatureAs true "tk" tk)
   ];
 
   # Tcl code doesn't pass const strings to API
@@ -97,6 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook # current volume is tracked in $HOME/.hcwd
+  ];
+
   installCheckPhase =
     let
       diskLabel = "Test Disk";
@@ -104,9 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       runHook preInstallCheck
 
-      # current volume is tracked in $HOME/.hcwd
-      export HOME=$(mktemp -d)
-
       # Allow pipeline to fail here
       set +o pipefail
       yes | head -c 819200 > disk.hfs
