From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] herdr-core: 0.1.22 -> 0.1.23
Date: Fri, 04 Dec 2026 22:14:33 +0000
Message-ID: <597691.patch.b9853d02fa88@nixpkgs.nixlore.dev>
In-Reply-To: <597691@nixpkgs.nixlore.dev>
References: <597691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597691/commits/b9853d02fa880ac96a3c99a45796076c6aeba21c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/herdrdev/herdr-core/compare/v0.1.22...v0.1.23

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.0
---
 pkgs/by-name/he/herdr-core/package.nix | 27 +++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
index f5694acc1f08..e6253c42dd41 100644
--- a/pkgs/by-name/he/herdr-core/package.nix
+++ b/pkgs/by-name/he/herdr-core/package.nix
@@ -23,7 +23,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-core";
-  version = "0.1.22";
+  version = "0.1.23";
 
   __structuredAttrs = true;
 
@@ -32,10 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-core";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-di4jTvmZrMnXCMBli18HCAAKmC23VaydWL1to87y2Ms=";
+    hash = "sha256-WIVxDba9IIr4sjIxJLrMcz2fAwVrvG6BWJgsSL6vJnM=";
   };
 
-  cargoHash = "sha256-TeKSnj/87ABBPpiiU52p1XCTzkq0KueGSS4UJzdDbmY=";
+  cargoHash = "sha256-vZqzquKU41j3NeEGdzJc/EvTSaz/JDXiHFRlQ9nE0Ls=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -114,11 +114,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail 'run("sha256sum"' 'run("${lib.getExe' coreutils "sha256sum"}"' \
         --replace-fail '_ => "tar".into()' '_ => "${lib.getExe' libarchive "bsdtar"}".into()'
 
-      # A first start over SSH reads the login environment by having the
-      # login shell run /usr/bin/env, which the sandbox lacks.
-      substituteInPlace crates/herdr-core/src/platform/linux_login.rs \
-        --replace-fail '/usr/bin/env -0' '${lib.getExe' coreutils "env"} -0'
-
       # To set up a machine with the same OS and CPU, hc copies its own
       # binary there. This binary loads its libraries from /nix/store and
       # calls the tools pinned above, so the copy fails on any machine that
@@ -134,15 +129,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
       substituteInPlace crates/herdr-core/src/remote/tests.rs \
         --replace-fail 'std::path::PathBuf::from(format!("/var/tmp/hc-poll-{}"' 'crate::test_tmp().join(format!("hc-poll-{}"'
 
-      # The login environment tests use /bin/bash as the login shell.
+      # Login profiles in the tests need tools even when the login PATH
+      # points to system directories outside the sandbox.
       substituteInPlace crates/herdr-core/tests/login_environment.rs \
-        --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
+        --replace-fail '"/bin/bash"' '"${lib.getExe bash}"' \
+        --replace-fail 'sleep 30\n' '${lib.getExe' coreutils "sleep"} 30\n' \
+        --replace-fail 'sleep 60 &' '${lib.getExe' coreutils "sleep"} 60 &' \
+        --replace-fail 'head -c 4194304' '${lib.getExe' coreutils "head"} -c 4194304' \
+        --replace-fail 'touch \"$HOME/overrun\"' '${lib.getExe' coreutils "touch"} \"$HOME/overrun\"'
+
+      substituteInPlace crates/herdr-core/tests/resume.rs \
+        --replace-fail '"/bin/bash"' '"${lib.getExe bash}"' \
+        --replace-fail "export PATH='{}':" "export PATH='{}':${remoteBin}:"
 
       # The fake ssh in the tests gives the other machine PATH=/usr/bin:/bin,
       # which the sandbox lacks.
       substituteInPlace crates/herdr-core/tests/common/mod.rs \
         --replace-fail ':/usr/bin:/bin ' ':${remoteBin} ' \
-        --replace-fail 'PATH=/usr/bin:/bin ' 'PATH=${remoteBin} '
+        --replace-fail 'PATH=/usr/bin:/bin ' 'PATH=${remoteBin} ' \
+        --replace-fail 'HC_SESSION=test HC_SETTLE_MS=0' 'SHELL=${lib.getExe bash} HC_SESSION=test HC_SETTLE_MS=0'
 
       # The installer tests run install.sh with /usr/bin:/bin as PATH to hide
       # any installed hc; the sandbox lacks both directories.
