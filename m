From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixVersions: delete dead detect-rosetta-via-runtime-file.patch
Date: Mon, 19 Oct 2026 21:16:55 +0000
Message-ID: <576127.patch.65bf0fcac75d@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127/commits/65bf0fcac75d59c1c07a1a7949c1f80486ab8e73
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been backported but also 2.31 has been removed in the previous
commit, so another reason it's dead.
---
 .../nix/detect-rosetta-via-runtime-file.patch | 36 -------------------
 1 file changed, 36 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch

diff --git a/pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch b/pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch
deleted file mode 100644
index e8cf7fc8d88d..000000000000
--- a/pkgs/tools/package-management/nix/detect-rosetta-via-runtime-file.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-Backport of https://github.com/NixOS/nix/pull/16067 to Nix 2.31.
-Upstream commit: 53f62712aa8d66bf7198c78962cd7574e0667a92
-
-Detect Rosetta without spawning arch during static initialization of libnixstore.
-When DYLD_INSERT_LIBRARIES preloads libnixstore, a GNU arch found through PATH
-loads the same library and recursively starts another probe.
-
-The include context is adjusted for Nix 2.31's archive.hh include.
-
-diff --git a/src/libstore/globals.cc b/src/libstore/globals.cc
---- a/src/libstore/globals.cc
-+++ b/src/libstore/globals.cc
-@@ -2,6 +2,7 @@
- #include "nix/util/config-global.hh"
- #include "nix/util/current-process.hh"
- #include "nix/util/archive.hh"
-+#include "nix/util/file-system.hh"
- #include "nix/util/args.hh"
- #include "nix/util/abstract-setting-to-json.hh"
- #include "nix/util/compute-levels.hh"
-@@ -225,11 +226,11 @@ StringSet Settings::getDefaultExtraPlatforms()
-     // machines. Note that we can’t force processes from executing
-     // x86_64 in aarch64 environments or vice versa since they can
-     // always exec with their own binary preferences.
-+    //
-+    // The runtime file exists iff Rosetta 2 is installed; checking it avoids
-+    // spawning a subprocess during static initialization of `settings`.
-     if (std::string{NIX_LOCAL_SYSTEM} == "aarch64-darwin"
--        && runProgram(
--               RunOptions{.program = "arch", .args = {"-arch", "x86_64", "/usr/bin/true"}, .mergeStderrToStdout = true})
--                   .first
--               == 0)
-+        && pathExists("/Library/Apple/usr/libexec/oah/libRosettaRuntime"))
-         extraPlatforms.insert("x86_64-darwin");
- #endif
- 
