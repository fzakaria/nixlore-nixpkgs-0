From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_31: fix Cachix build hang on Darwin
Date: Sat, 12 Sep 2026 15:00:02 +0000
Message-ID: <562617.patch.7470d1394df4@nixpkgs.nixlore.dev>
In-Reply-To: <562617@nixpkgs.nixlore.dev>
References: <562617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562617/commits/7470d1394df4e14d8c0d978f96530a8af5e0c594
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preloading libnixstore with DYLD_INSERT_LIBRARIES makes the Rosetta probe
recurse when arch resolves to GNU coreutils. This hangs Cachix while GHC
loads its dependencies for Template Haskell, before the test phase.

Backport NixOS/nix#16067 to detect Rosetta through its runtime file instead
of spawning arch. Adjust the include context for Nix 2.31 and apply the
patch only on Darwin, keeping Linux derivations unchanged.

Built Cachix on aarch64-darwin: 116 examples, 0 failures. Nix's functional
suite passed 169 tests with 32 skips. GNU arch also runs successfully with
the patched libraries preloaded.

Fixes https://github.com/NixOS/nixpkgs/issues/562481

Assisted-by: Codex (GPT-6)
---
 pkgs/tools/package-management/nix/default.nix |  8 ++++-
 .../nix/detect-rosetta-via-runtime-file.patch | 36 +++++++++++++++++++
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 83280a2a6a4a..d31924e6c384 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -167,7 +167,13 @@ lib.makeExtensible (
             hash = "sha256-b7fhCXxl9qKTNPQvG8T/+nOxB95kalt9/aSY+ZSRctk=";
           };
         }).appendPatches
-          [ ];
+          (
+            lib.optionals stdenv.hostPlatform.isDarwin [
+              # Avoid recursive arch probes when libnixstore is preloaded by Cachix.
+              # https://github.com/NixOS/nixpkgs/issues/562481
+              ./detect-rosetta-via-runtime-file.patch
+            ]
+          );
 
       nix_2_31 = addTests "nix_2_31" self.nixComponents_2_31.nix-everything;
 
diff --git a/pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch b/pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch
new file mode 100644
index 000000000000..e8cf7fc8d88d
--- /dev/null
+++ b/pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch
@@ -0,0 +1,36 @@
+Backport of https://github.com/NixOS/nix/pull/16067 to Nix 2.31.
+Upstream commit: 53f62712aa8d66bf7198c78962cd7574e0667a92
+
+Detect Rosetta without spawning arch during static initialization of libnixstore.
+When DYLD_INSERT_LIBRARIES preloads libnixstore, a GNU arch found through PATH
+loads the same library and recursively starts another probe.
+
+The include context is adjusted for Nix 2.31's archive.hh include.
+
+diff --git a/src/libstore/globals.cc b/src/libstore/globals.cc
+--- a/src/libstore/globals.cc
++++ b/src/libstore/globals.cc
+@@ -2,6 +2,7 @@
+ #include "nix/util/config-global.hh"
+ #include "nix/util/current-process.hh"
+ #include "nix/util/archive.hh"
++#include "nix/util/file-system.hh"
+ #include "nix/util/args.hh"
+ #include "nix/util/abstract-setting-to-json.hh"
+ #include "nix/util/compute-levels.hh"
+@@ -225,11 +226,11 @@ StringSet Settings::getDefaultExtraPlatforms()
+     // machines. Note that we can’t force processes from executing
+     // x86_64 in aarch64 environments or vice versa since they can
+     // always exec with their own binary preferences.
++    //
++    // The runtime file exists iff Rosetta 2 is installed; checking it avoids
++    // spawning a subprocess during static initialization of `settings`.
+     if (std::string{NIX_LOCAL_SYSTEM} == "aarch64-darwin"
+-        && runProgram(
+-               RunOptions{.program = "arch", .args = {"-arch", "x86_64", "/usr/bin/true"}, .mergeStderrToStdout = true})
+-                   .first
+-               == 0)
++        && pathExists("/Library/Apple/usr/libexec/oah/libRosettaRuntime"))
+         extraPlatforms.insert("x86_64-darwin");
+ #endif
+ 
