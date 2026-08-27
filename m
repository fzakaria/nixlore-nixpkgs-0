From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: fix build on Darwin
Date: Thu, 27 Aug 2026 22:18:33 +0000
Message-ID: <557184.patch.40a3dc9867b8@nixpkgs.nixlore.dev>
In-Reply-To: <557184@nixpkgs.nixlore.dev>
References: <557184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557184/commits/40a3dc9867b80479ad5215a5569fce8f0807d4bb
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tcl_cv_sys_version` is intended to be set to `$(uname -s)-$(uname -r)`,
but we were only passing effectively `$(uname -s)`.
---
 pkgs/development/interpreters/tcl/generic.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 4a8d6dfa50c0..6099bd14b079 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -94,7 +94,13 @@ stdenv.mkDerivation (finalAttrs: {
   autoreconfFlags = "--force --verbose";
 
   configureFlags = [
-    "tcl_cv_sys_version=${stdenv.hostPlatform.uname.system}"
+    # tcl_cv_sys_version is intended to be set to `$(uname -s)-$(uname -r)`.
+    "tcl_cv_sys_version=${
+      lib.concatStringsSep "-" [
+        stdenv.hostPlatform.uname.system
+        (lib.optionalString (stdenv.hostPlatform.uname.release != null) stdenv.hostPlatform.uname.release)
+      ]
+    }"
     # During cross compilation, the tcl build system assumes that libc
     # functions are broken if it cannot test if they are broken or not and
     # then causes a link error on static platforms due to symbol conflict.
