From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap.musl-*: Fix locale bugs
Date: Fri, 06 Mar 2026 12:21:05 +0000
Message-ID: <497199.patch.eb9dd0ef7c73@nixpkgs.nixlore.dev>
In-Reply-To: <497199@nixpkgs.nixlore.dev>
References: <497199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497199/commits/eb9dd0ef7c73f946aec0818c297ed66587df3fd4
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locale-related text processing bugs patched by upstream:
- CVE-2025-26519
- CVE-2020-28928

Impact appears to be low, as these musls are internal to
minimal-bootstrap. Specifically, stdenv tests ensure that these
packages are not present in the runtime closure of stdenv.

However, these patches are still useful, because the unpatched
musl-static caused gnulib test errors in diffutils in my other PR.
---
 .../linux/minimal-bootstrap/musl/default.nix     | 16 ++++++++++++++++
 .../linux/minimal-bootstrap/musl/static.nix      | 16 ++++++++++++++++
 .../linux/minimal-bootstrap/musl/tcc.nix         | 13 +++++++++++++
 3 files changed, 45 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
index 79ca931501d6..33419675879b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
@@ -8,6 +8,7 @@
   binutils,
   gnumake,
   gnugrep,
+  gnupatch,
   gnused,
   gnutar,
   gzip,
@@ -20,6 +21,19 @@ let
     url = "https://musl.libc.org/releases/musl-${version}.tar.gz";
     hash = "sha256-qaEYu+hNh2TaDqDSizqz+uhHf8fkCF2QECuFlvx8deQ=";
   };
+
+  patches = [
+    (fetchurl {
+      name = "locale-fix-1.patch";
+      url = "https://www.openwall.com/lists/musl/2025/02/13/1/1";
+      hash = "sha256-CJb821El2dByP04WXxPCCYMOcEWnXLpOhYBgg3y3KS4=";
+    })
+    (fetchurl {
+      name = "locale-fix-2.patch";
+      url = "https://www.openwall.com/lists/musl/2025/02/13/1/2";
+      hash = "sha256-BiD87k6KTlLr4ep14rUdIZfr2iQkicBYaSTq+p6WBqE=";
+    })
+  ];
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -31,6 +45,7 @@ bash.runCommand "${pname}-${version}"
       gnumake
       gnused
       gnugrep
+      gnupatch
       gnutar
       gzip
     ];
@@ -64,6 +79,7 @@ bash.runCommand "${pname}-${version}"
     cd musl-${version}
 
     # Patch
+    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
     # https://github.com/ZilchOS/bootstrap-from-tcc/blob/2e0c68c36b3437386f786d619bc9a16177f2e149/using-nix/2a3-intermediate-musl.nix
     sed -i 's|/bin/sh|${bash}/bin/bash|' \
       tools/*.sh
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
index 2376db89984e..66d3f6c29b2b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
@@ -9,6 +9,7 @@
   findutils,
   gnumake,
   gnugrep,
+  gnupatch,
   gnused,
   gnutar,
   gzip,
@@ -22,6 +23,19 @@ let
     url = "https://musl.libc.org/releases/musl-${version}.tar.gz";
     hash = "sha256-qaEYu+hNh2TaDqDSizqz+uhHf8fkCF2QECuFlvx8deQ=";
   };
+
+  patches = [
+    (fetchurl {
+      name = "locale-fix-1.patch";
+      url = "https://www.openwall.com/lists/musl/2025/02/13/1/1";
+      hash = "sha256-CJb821El2dByP04WXxPCCYMOcEWnXLpOhYBgg3y3KS4=";
+    })
+    (fetchurl {
+      name = "locale-fix-2.patch";
+      url = "https://www.openwall.com/lists/musl/2025/02/13/1/2";
+      hash = "sha256-BiD87k6KTlLr4ep14rUdIZfr2iQkicBYaSTq+p6WBqE=";
+    })
+  ];
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -32,6 +46,7 @@ bash.runCommand "${pname}-${version}"
       binutils
       findutils
       gnumake
+      gnupatch
       gnused
       gnugrep
       gnutar
@@ -67,6 +82,7 @@ bash.runCommand "${pname}-${version}"
     cd musl-${version}
 
     # Patch
+    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
     # https://github.com/ZilchOS/bootstrap-from-tcc/blob/2e0c68c36b3437386f786d619bc9a16177f2e149/using-nix/2a3-intermediate-musl.nix
     sed -i 's|/bin/sh|${lib.getExe bash}|' \
       tools/*.sh
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix
index 942399975fe8..610f70f87535 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/tcc.nix
@@ -32,6 +32,18 @@ let
       hash = "sha256-wd2Aev1zPJXy3q933aiup5p1IMKzVJBquAyl3gbK4PU=";
     })
   ];
+  patchesPath1 = [
+    (fetchurl {
+      name = "locale-fix-1.patch";
+      url = "https://www.openwall.com/lists/musl/2025/02/13/1/1";
+      hash = "sha256-CJb821El2dByP04WXxPCCYMOcEWnXLpOhYBgg3y3KS4=";
+    })
+    (fetchurl {
+      name = "locale-fix-2.patch";
+      url = "https://www.openwall.com/lists/musl/2025/02/13/1/2";
+      hash = "sha256-BiD87k6KTlLr4ep14rUdIZfr2iQkicBYaSTq+p6WBqE=";
+    })
+  ];
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -54,6 +66,7 @@ bash.runCommand "${pname}-${version}"
 
     # Patch
     ${lib.concatMapStringsSep "\n" (f: "patch -Np0 -i ${f}") patches}
+    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patchesPath1}
     # tcc does not support complex types
     rm -rf src/complex
     # Configure fails without this
