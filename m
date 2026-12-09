From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd: enable structuredAttrs
Date: Wed, 09 Dec 2026 04:50:13 +0000
Message-ID: <599690.patch.6bfa4e822b51@nixpkgs.nixlore.dev>
In-Reply-To: <599690@nixpkgs.nixlore.dev>
References: <599690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599690/commits/6bfa4e822b51034f385a18ff961afff73b70c9b0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 .../bsd/openbsd/pkgs/mkDerivation.nix         | 27 +++++++++++--------
 .../bsd/openbsd/pkgs/rtld/package.nix         |  2 +-
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
index c00b2438531c..ce1d2419af43 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
@@ -79,17 +79,26 @@ lib.makeOverridable (
       ]
       ++ (attrs.extraNativeBuildInputs or [ ]);
 
-      HOST_SH = stdenv'.shell;
+      env = rec {
+        HOST_SH = stdenv'.shell;
 
-      MACHINE = machineMap.${stdenv'.hostPlatform.parsed.cpu.name};
-      MACHINE_ARCH = archMap.${stdenv'.hostPlatform.parsed.cpu.name};
-      MACHINE_CPU = MACHINE_ARCH;
+        MACHINE = machineMap.${stdenv'.hostPlatform.parsed.cpu.name};
+        MACHINE_ARCH = archMap.${stdenv'.hostPlatform.parsed.cpu.name};
+        MACHINE_CPU = MACHINE_ARCH;
 
-      TARGET_MACHINE_ARCH = archMap.${stdenv'.targetPlatform.parsed.cpu.name};
-      TARGET_MACHINE_CPU = TARGET_MACHINE_ARCH;
+        TARGET_MACHINE_ARCH = archMap.${stdenv'.targetPlatform.parsed.cpu.name};
+        TARGET_MACHINE_CPU = TARGET_MACHINE_ARCH;
+      }
+      // lib.optionalAttrs stdenv'.hasCC {
+        # TODO should CC wrapper set this?
+        CPP = "${stdenv'.cc.targetPrefix}cpp";
+      }
+      // lib.optionalAttrs stdenv'.hostPlatform.isStatic { NOLIBSHARED = true; }
+      // (attrs.env or { });
 
       COMPONENT_PATH = attrs.path or null;
 
+      __structuredAttrs = true;
       strictDeps = true;
 
       meta = {
@@ -102,16 +111,12 @@ lib.makeOverridable (
       }
       // attrs.meta or { };
     }
-    // lib.optionalAttrs stdenv'.hasCC {
-      # TODO should CC wrapper set this?
-      CPP = "${stdenv'.cc.targetPrefix}cpp";
-    }
     // lib.optionalAttrs (attrs.headersOnly or false) {
       installPhase = "includesPhase";
       dontBuild = true;
     }
-    // lib.optionalAttrs stdenv'.hostPlatform.isStatic { NOLIBSHARED = true; }
     // (removeAttrs attrs [
+      "env"
       "extraNativeBuildInputs"
       "meta"
     ])
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
index 8e6a1478f1f9..975094af9210 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rtld/package.nix
@@ -15,7 +15,7 @@ mkDerivation {
 
   libcMinimal = true;
 
-  NIX_CFLAGS_COMPILE = "-Wno-error";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
   makeFlags = [ "STACK_PROTECTOR=1" ];
 
