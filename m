From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxfer: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 21:53:47 +0000
Message-ID: <515200.patch.3488fd95a53f@nixpkgs.nixlore.dev>
In-Reply-To: <515200@nixpkgs.nixlore.dev>
References: <515200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515200/commits/3488fd95a53fd512341a78229a8c445fa54beed6
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. The script's
internal `AWK=$( which awk )` / `RSYNC=$( which rsync )` resolution
finds them via PATH at runtime, replacing what resholve's
fix.\$AWK/\$RSYNC pinned at build time. The existing postPatch
substitutions for LCAT and LZFS remain. fake/keep/execer have no
runtime equivalent and are dropped.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/zx/zxfer/package.nix | 68 ++++++++++++-------------------
 1 file changed, 27 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/zx/zxfer/package.nix b/pkgs/by-name/zx/zxfer/package.nix
index 5de94bd3f1c7..448a514b4d30 100644
--- a/pkgs/by-name/zx/zxfer/package.nix
+++ b/pkgs/by-name/zx/zxfer/package.nix
@@ -1,38 +1,42 @@
 {
   lib,
-  bash,
   fetchFromGitHub,
   installShellFiles,
+  makeWrapper,
+  stdenvNoCC,
+
   coreutils,
   gawk,
   gnugrep,
   gnused,
   openssh,
-  resholve,
   rsync,
   which,
   zfs,
 }:
 
-resholve.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zxfer";
   version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "allanjude";
     repo = "zxfer";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-11SQJcD3GqPYBIgaycyKkc62/diVKPuuj2Or97j+NZY=";
   };
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
 
   # these may point to paths on remote systems, calculated at runtime, thus we cannot fix them
   # we can only set their initial values, and let them remain dynamic
   postPatch = ''
     substituteInPlace zxfer \
-      --replace 'LCAT=""'                'LCAT=${coreutils}/bin/cat' \
-      --replace 'LZFS=$( which zfs )'    'LZFS=${zfs}/bin/zfs'
+      --replace-fail 'LCAT=""'             'LCAT=${coreutils}/bin/cat' \
+      --replace-fail 'LZFS=$( which zfs )' 'LZFS=${zfs}/bin/zfs'
   '';
 
   installPhase = ''
@@ -44,45 +48,27 @@ resholve.mkDerivation rec {
     runHook postInstall
   '';
 
-  solutions.default = {
-    scripts = [ "bin/zxfer" ];
-    interpreter = "${bash}/bin/sh";
-    inputs = [
-      coreutils
-      gawk
-      gnugrep
-      gnused
-      openssh
-      rsync
-      which
-    ];
-    fake.external = [
-      "kldload" # bsd builtin
-      "kldstat" # bsd builtin
-      "svcadm" # solaris builtin
-    ];
-    keep = {
-      "$LCAT" = true;
-      "$LZFS" = true;
-      "$PROGRESS_DIALOG" = true;
-      "$RZFS" = true;
-      "$input_optionts" = true;
-      "$option_O" = true;
-      "$option_T" = true;
-    };
-    fix = {
-      "$AWK" = [ "awk" ];
-      "$RSYNC" = [ "rsync" ];
-    };
-    execer = [ "cannot:${rsync}/bin/rsync" ];
-  };
+  postFixup = ''
+    wrapProgram $out/bin/zxfer \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gawk
+          gnugrep
+          gnused
+          openssh
+          rsync
+          which
+        ]
+      }
+  '';
 
   meta = {
     description = "Popular script for managing ZFS snapshot replication";
     homepage = "https://github.com/allanjude/zxfer";
-    changelog = "https://github.com/allanjude/zxfer/releases/tag/v${version}";
+    changelog = "https://github.com/allanjude/zxfer/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     maintainers = [ ];
     mainProgram = "zxfer";
   };
-}
+})
