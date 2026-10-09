From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmoncfg: 1.9.1 -> 1.22.1
Date: Fri, 09 Oct 2026 12:31:00 +0000
Message-ID: <572107.patch.0a5a7afce688@nixpkgs.nixlore.dev>
In-Reply-To: <572107@nixpkgs.nixlore.dev>
References: <572107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572107/commits/0a5a7afce688a1a75bd317f234455f2689c69a9c
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmoncfg/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
index 7730ad03e6ef..f4c2a628b545 100644
--- a/pkgs/by-name/hy/hyprmoncfg/package.nix
+++ b/pkgs/by-name/hy/hyprmoncfg/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyprmoncfg";
-  version = "1.9.1";
+  version = "1.22.1";
 
   __structuredAttrs = true;
 
@@ -19,11 +19,14 @@ buildGoModule (finalAttrs: {
     owner = "crmne";
     repo = "hyprmoncfg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LCZ1F30Ix4NnWYPI3WkL03jke9XW1cB5CWxmVSrdYYI=";
+    hash = "sha256-G7H/xPfmAcrvyHID95UM9hTBAw5UHSFh3NEJjpsb+sQ=";
   };
 
   vendorHash = "sha256-gQbjvdKtO0hCXrs9RnWo1s0YeHf5W9t+8AgS2ELXlPo=";
 
+  # documentation helper, not meant to be installed
+  excludedPackages = [ "scripts/capture-fixture" ];
+
   env.CGO_ENABLED = 0;
 
   ldflags = [
@@ -45,14 +48,11 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
 
   postPatch = ''
-    substituteInPlace internal/daemon/daemon_test.go \
-      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'
-    substituteInPlace internal/apply/apply_test.go \
-      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}' \
-      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}' \
-      --replace-fail '#!/bin/sh' '#!${lib.getExe bash}'
-    substituteInPlace internal/hypr/client_test.go \
-      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}'
+    for shebang in '#!/bin/bash' '#!/usr/bin/env bash'; do
+      for f in $(grep -rlF "$shebang" --include='*_test.go' .); do
+        substituteInPlace "$f" --replace-fail "$shebang" '#!${lib.getExe bash}'
+      done
+    done
   '';
 
   preCheck = ''
