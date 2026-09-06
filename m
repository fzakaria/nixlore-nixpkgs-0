From: "yyovil" <itsyyovil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: add PURLs to common-path packages
Date: Sun, 06 Sep 2026 20:42:33 +0000
Message-ID: <560684.patch.1eb1424ad2d0@nixpkgs.nixlore.dev>
In-Reply-To: <560684@nixpkgs.nixlore.dev>
References: <560684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560684/commits/1eb1424ad2d030148ac2ce5831604e32a639df7e
X-GitHub-Login: yyovil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Populate explicit identifiers for the 14 fetchurl-based packages in
stdenv's common PATH, using each package definition's version.

Adapt the additions to the current package locations and finalAttrs
scoping when rebasing onto master.

Assisted-by: Codex (GPT-5 and GPT-6)
Assisted-by: Codex (GPT-6 Astra; reasoning effort: high)
---
 pkgs/by-name/co/coreutils/package.nix    | 4 ++++
 pkgs/by-name/di/diffutils/package.nix    | 4 ++++
 pkgs/by-name/gn/gnugrep/package.nix      | 4 ++++
 pkgs/by-name/gn/gnumake/package.nix      | 4 ++++
 pkgs/by-name/gn/gnupatch/package.nix     | 4 ++++
 pkgs/by-name/gn/gnutar/package.nix       | 4 ++++
 pkgs/by-name/xz/xz/package.nix           | 4 ++++
 pkgs/shells/bash/5.nix                   | 4 ++++
 pkgs/tools/compression/bzip2/default.nix | 4 ++++
 pkgs/tools/compression/gzip/default.nix  | 4 ++++
 pkgs/tools/misc/file/default.nix         | 4 ++++
 pkgs/tools/misc/findutils/default.nix    | 4 ++++
 pkgs/tools/text/gawk/default.nix         | 4 ++++
 pkgs/tools/text/gnused/default.nix       | 4 ++++
 14 files changed, 56 insertions(+)

diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index 696a0844475e..23ed30d8b183 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -292,5 +292,9 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = with lib.platforms; unix ++ windows;
     priority = 10;
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/coreutils@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/by-name/di/diffutils/package.nix b/pkgs/by-name/di/diffutils/package.nix
index ad36dd91eed9..02ef530bb9ba 100644
--- a/pkgs/by-name/di/diffutils/package.nix
+++ b/pkgs/by-name/di/diffutils/package.nix
@@ -91,5 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
       das_j
       helsinki-Jo
     ];
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/diffutils@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/by-name/gn/gnugrep/package.nix b/pkgs/by-name/gn/gnugrep/package.nix
index 03b965b7268b..51860511e067 100644
--- a/pkgs/by-name/gn/gnugrep/package.nix
+++ b/pkgs/by-name/gn/gnugrep/package.nix
@@ -115,6 +115,10 @@ stdenv.mkDerivation (finalAttrs: {
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version // {
       product = "grep";
     };
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/gnugrep@${finalAttrs.version}";
+    };
   };
 
   passthru = {
diff --git a/pkgs/by-name/gn/gnumake/package.nix b/pkgs/by-name/gn/gnumake/package.nix
index bde1af39133b..fcfecc271d62 100644
--- a/pkgs/by-name/gn/gnumake/package.nix
+++ b/pkgs/by-name/gn/gnumake/package.nix
@@ -102,5 +102,9 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "make";
     maintainers = with lib.maintainers; [ mdaniels5757 ];
     platforms = lib.platforms.all;
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/gnumake@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/by-name/gn/gnupatch/package.nix b/pkgs/by-name/gn/gnupatch/package.nix
index 361365accfb3..a87bf7ee0290 100644
--- a/pkgs/by-name/gn/gnupatch/package.nix
+++ b/pkgs/by-name/gn/gnupatch/package.nix
@@ -47,5 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ mdaniels5757 ];
     platforms = lib.platforms.all;
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/patch@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/by-name/gn/gnutar/package.nix b/pkgs/by-name/gn/gnutar/package.nix
index c7b072b71d10..6ac5380df107 100644
--- a/pkgs/by-name/gn/gnutar/package.nix
+++ b/pkgs/by-name/gn/gnutar/package.nix
@@ -93,5 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     platforms = lib.platforms.all;
     priority = 10;
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/gnutar@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/by-name/xz/xz/package.nix b/pkgs/by-name/xz/xz/package.nix
index 1313bc1779a2..571e7d40f204 100644
--- a/pkgs/by-name/xz/xz/package.nix
+++ b/pkgs/by-name/xz/xz/package.nix
@@ -104,5 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     pkgConfigModules = [ "liblzma" ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "tukaani" finalAttrs.version;
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/xz@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..a51ecce5bc84 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -295,5 +295,9 @@ lib.warnIf (withDocs != null)
           version = lib.elemAt versionSplit 0;
           update = lib.elemAt versionSplit 2;
         };
+      identifiers.purlParts = {
+        type = "nix";
+        spec = "nixpkgs/bash@${fa.version}";
+      };
     };
   })
diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index 11d964fd2f06..a6da0aa1a64d 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -82,6 +82,10 @@ stdenv.mkDerivation (
       pkgConfigModules = [ "bzip2" ];
       platforms = lib.platforms.all;
       maintainers = with lib.maintainers; [ mic92 ];
+      identifiers.purlParts = {
+        type = "nix";
+        spec = "nixpkgs/bzip2@${finalAttrs.version}";
+      };
     };
   }
 )
diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index 707a46ad6efe..42025eca6028 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -109,5 +109,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "gzip";
     maintainers = [ lib.maintainers.mdaniels5757 ];
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/gzip@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index 99786b8e4dd7..705a3063f036 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -68,5 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkgConfigModules = [ "libmagic" ];
     platforms = lib.platforms.all;
     mainProgram = "file";
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/file@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 7540239528f0..626393a1529d 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -110,5 +110,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.mdaniels5757 ];
     teams = [ lib.teams.security-review ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/findutils@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index 955c6b8d892f..bc021d1c3dd2 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -129,5 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
       helsinki-Jo
     ];
     mainProgram = "gawk";
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/gawk@${finalAttrs.version}";
+    };
   };
 })
diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
index ba45205c1359..93f90f97d05b 100644
--- a/pkgs/tools/text/gnused/default.nix
+++ b/pkgs/tools/text/gnused/default.nix
@@ -53,5 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mic92 ];
     mainProgram = "sed";
+    identifiers.purlParts = {
+      type = "nix";
+      spec = "nixpkgs/gnused@${finalAttrs.version}";
+    };
   };
 })
