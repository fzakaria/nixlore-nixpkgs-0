From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] minimal-bootstrap.gcc*: fix eval on unsupported systems
Date: Thu, 05 Feb 2026 19:40:08 +0000
Message-ID: <487398.patch.7b003934c437@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/7b003934c43705f9a856c212e533277c3846151f
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI evaluates minimal-bootstrap on all systems including darwin.

The system-specific attrset lookups in gcc/4.nix, gcc/4.cxx.nix, and gcc/glibc.nix crash eval on darwin because they use `.${buildPlatform.system}` without an `or` fallback, producing an
uncatchable missing-attribute error.

Fix by adding `or (throw ...)` to system lookups (catchable by tryEval), hardcoding version strings in meta.description to avoid forcing system-dependent values during eval, and correcting meta.platforms from unix to linux
---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix | 6 +++---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix     | 6 +++---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix | 4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix
index 87ab4e777ce3..008e7405d657 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.cxx.nix
@@ -44,7 +44,7 @@ let
       x86_64-linux = altSources.release;
       aarch64-linux = altSources.aarch64Backport;
     }
-    .${buildPlatform.system};
+    .${buildPlatform.system} or (throw "Unsupported system: ${buildPlatform.system}");
   src = altSource.src;
   version = altSource.version;
   dir = altSource.dir;
@@ -113,11 +113,11 @@ bash.runCommand "${pname}-${version}"
         '';
 
     meta = {
-      description = "GNU Compiler Collection, version ${version}";
+      description = "GNU Compiler Collection, version 4.7 (C++)";
       homepage = "https://gcc.gnu.org";
       license = lib.licenses.gpl3Plus;
       teams = [ lib.teams.minimal-bootstrap ];
-      platforms = lib.platforms.unix;
+      platforms = lib.platforms.linux;
       mainProgram = "gcc";
     };
   }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix
index 24fc68d7cea2..5c7b2cad46cb 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.nix
@@ -42,7 +42,7 @@ let
       x86_64-linux = altSources.release;
       aarch64-linux = altSources.aarch64Backport;
     }
-    .${buildPlatform.system};
+    .${buildPlatform.system} or (throw "Unsupported system: ${buildPlatform.system}");
   src = altSource.src;
   version = altSource.version;
   dir = altSource.dir;
@@ -95,11 +95,11 @@ bash.runCommand "${pname}-${version}"
       '';
 
     meta = {
-      description = "GNU Compiler Collection, version ${version}";
+      description = "GNU Compiler Collection, version 4.7";
       homepage = "https://gcc.gnu.org";
       license = lib.licenses.gpl3Plus;
       teams = [ lib.teams.minimal-bootstrap ];
-      platforms = lib.platforms.unix;
+      platforms = lib.platforms.linux;
       mainProgram = "gcc";
     };
   }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
index 6b8bc100951b..267c321a128b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
@@ -29,7 +29,7 @@ let
       i686-linux = "ld-linux.so.2";
       x86_64-linux = "ld-linux-x86-64.so.2";
     }
-    .${hostPlatform.system};
+    .${hostPlatform.system} or (throw "Unsupported system: ${hostPlatform.system}");
 
   src = fetchurl {
     url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
@@ -106,7 +106,7 @@ bash.runCommand "${pname}-${version}"
       homepage = "https://gcc.gnu.org";
       license = lib.licenses.gpl3Plus;
       teams = [ lib.teams.minimal-bootstrap ];
-      platforms = lib.platforms.unix;
+      platforms = lib.platforms.linux;
       mainProgram = "gcc";
     };
   }
