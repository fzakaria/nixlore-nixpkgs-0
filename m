From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esh: 0.1.1 -> 0.3.2
Date: Mon, 04 May 2026 05:18:09 +0000
Message-ID: <516334.patch.c93d5e8a49d1@nixpkgs.nixlore.dev>
In-Reply-To: <516334@nixpkgs.nixlore.dev>
References: <516334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516334/commits/c93d5e8a49d1be61a01096af632082a0884fb699
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esh/package.nix | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/es/esh/package.nix b/pkgs/by-name/es/esh/package.nix
index ec15fc45fa59..b6a1703ca54b 100644
--- a/pkgs/by-name/es/esh/package.nix
+++ b/pkgs/by-name/es/esh/package.nix
@@ -9,11 +9,14 @@
   runtimeShell,
   binlore,
   versionCheckHook,
+  esh,
+  coreutils,
+  util-linux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "esh";
-  version = "0.1.1";
+  version = "0.3.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,31 +25,39 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jirutka";
     repo = "esh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3EhavdwqyHw9GFtCxzDzSrZSkZcY5vm2b8HRa0uUqrU=";
+    hash = "sha256-suwbUT8miOYMdTMw+vJm2URiDInhEczn0JG9K5KpEto=";
   };
 
   nativeBuildInputs = [ asciidoctor ];
 
-  buildInputs = [
-    gawk
-    gnused
-  ];
-
   makeFlags = [
     "prefix=$(out)"
     "DESTDIR="
   ];
 
   postPatch = ''
-    patchShebangs .
+    substituteInPlace tests/run-tests \
+        --replace-fail 'set -eu' "set -eu;export ESH_SHELL=${runtimeShell}"
     substituteInPlace esh \
         --replace-fail '"/bin/sh"' '"${runtimeShell}"' \
         --replace-fail '"awk"' '"${gawk}/bin/awk"' \
         --replace-fail 'sed' '${gnused}/bin/sed' \
         --replace-fail 'cat' '${coreutils}/bin/cat'
-    substituteInPlace tests/test-dump.exp \
-        --replace-fail '#!/bin/sh' '#!${runtimeShell}'
-  '';
+        --replace-fail 'sed -' '${gnused}/bin/sed -'
+    substituteInPlace tests/test-cli-no-args.exp2 \
+        --replace-fail '"/bin/sh"' '"${runtimeShell}"' \
+        --replace-fail '"awk"' '"${gawk}/bin/awk"'
+    substituteInPlace tests/test-cli-help.exp \
+        --replace-fail '"/bin/sh"' '"${runtimeShell}"' \
+        --replace-fail '"awk"' '"${gawk}/bin/awk"'
+    substituteInPlace tests/test-cli-dump.exp \
+        --replace-fail '!/bin/sh' '!${runtimeShell}'
+    substituteInPlace tests/test-eval-error.t \
+        --replace-fail 'cut' '${coreutils}/bin/cut' \
+        --replace-fail ' rev' ' ${util-linux}/bin/rev'
+    substituteInPlace tests/test-eval-error-nested.t \
+        --replace-fail 'cut' '${coreutils}/bin/cut' \
+        --replace-fail ' rev' ' ${util-linux}/bin/rev'
 
   doCheck = true;
   checkTarget = "test";
