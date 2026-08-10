From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/36] tcl: enable strictDeps
Date: Mon, 10 Aug 2026 13:22:48 +0000
Message-ID: <551143.patch.15581be65dc3@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/15581be65dc348e625b6f99abab96a9698e776ce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 13ab408ab607..8cec1272e35c 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -4,6 +4,7 @@
   callPackage,
   makeSetupHook,
   runCommand,
+  bashNonInteractive,
   tzdata,
   zip,
   zlib,
@@ -42,10 +43,15 @@ let
       zip
     ];
 
-    buildInputs = lib.optionals (lib.versionAtLeast version "9.0") [
+    buildInputs = [
+      bashNonInteractive
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "9.0") [
       zlib
     ];
 
+    strictDeps = true;
+
     preConfigure = ''
       cd unix
     '';
