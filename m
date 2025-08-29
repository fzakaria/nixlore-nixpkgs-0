From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] moarvm: clean up
Date: Fri, 29 Aug 2025 04:28:01 +0000
Message-ID: <438120.patch.4c6ad3adae89@nixpkgs.nixlore.dev>
In-Reply-To: <438120@nixpkgs.nixlore.dev>
References: <438120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438120/commits/4c6ad3adae89ae6c22a02c015dfeba480a03894c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/moarvm.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
index 5311402c8b09..6b717dac07e4 100644
--- a/pkgs/development/interpreters/rakudo/moarvm.nix
+++ b/pkgs/development/interpreters/rakudo/moarvm.nix
@@ -3,17 +3,18 @@
   stdenv,
   fetchFromGitHub,
   perl,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "moarvm";
   version = "2025.06";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
-    owner = "moarvm";
-    repo = "moarvm";
-    rev = version;
+    owner = "MoarVM";
+    repo = "MoarVM";
+    tag = finalAttrs.version;
     hash = "sha256-QtJ8cLAbsFJ26wkfQCbIMVU1ArWlAXjsQ/RJbQ0wRNo=";
     fetchSubmodules = true;
   };
@@ -30,10 +31,10 @@ stdenv.mkDerivation rec {
       --replace '`sw_vers -productVersion`' '"11.0"'
   '';
 
-  buildInputs = [ perl ];
-  doCheck = false; # MoarVM does not come with its own test suite
+  configureScript = "${lib.getExe perl} ./Configure.pl";
 
-  configureScript = "${perl}/bin/perl ./Configure.pl";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "VM with adaptive optimization and JIT compilation, built for Rakudo";
@@ -47,4 +48,4 @@ stdenv.mkDerivation rec {
     mainProgram = "moar";
     platforms = lib.platforms.unix;
   };
-}
+})
