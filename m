From: "rohan879" <rohanshah120603@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] herdr-core: 0.1.15 -> 0.1.18
Date: Sat, 07 Nov 2026 19:13:51 +0000
Message-ID: <584646.patch.3f308847fa55@nixpkgs.nixlore.dev>
In-Reply-To: <584646@nixpkgs.nixlore.dev>
References: <584646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584646/commits/3f308847fa55416453d61b8fe0d25aad9fe9f3c8
X-GitHub-Login: rohan879
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/herdrdev/herdr-core/blob/v0.1.18/CHANGELOG.md

Upstream renamed the line in machines.rs that the release-build patch
replaces, so the patch now targets the new line. The tests in this
release write to /var/tmp in two more files, need curl for an installer
test, and run the macOS release scripts, which call jq and openssl.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/he/herdr-core/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
index 64fb26736561..569bb8d353dd 100644
--- a/pkgs/by-name/he/herdr-core/package.nix
+++ b/pkgs/by-name/he/herdr-core/package.nix
@@ -14,14 +14,16 @@
   gnused,
   gnutar,
   gzip,
+  jq,
   libarchive,
+  openssl,
   python3,
   versionCheckHook,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-core";
-  version = "0.1.15";
+  version = "0.1.18";
 
   __structuredAttrs = true;
 
@@ -30,10 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-core";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-v0BFg3FEBkaf8DDIEFCj5GAuiFnNmW2r2vaBa+csWyo=";
+    hash = "sha256-MSq0Tzlv0/aOQvuXkeuVuGx3vpUauxI1YAeLpKy7WG4=";
   };
 
-  cargoHash = "sha256-vd9qS9g9Fx49hadRlXq1y4OnVo+btZdAvynxk8nbC4c=";
+  cargoHash = "sha256-d3dTX5qvikpkIABz0ecDjPu1pA0LsSmPu5j4Oum6R3c=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -118,10 +120,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # lacks those exact store paths. Every machine gets this version's
       # statically linked release build instead, as other CPUs already do.
       substituteInPlace crates/herdr-core/src/machines.rs \
-        --replace-fail 'let exe = if there == here {' 'let exe = if false {'
+        --replace-fail 'let bin = if there == here && (' 'let bin = if false && ('
 
       # The tests use /var/tmp, which the sandbox lacks.
-      for f in crates/herdr-core/{src/platform/systemd.rs,src/remote/tests.rs,src/runtime/tests.rs,tests/common/mod.rs,tests/m1.rs}; do
+      for f in crates/herdr-core/{src/platform/systemd.rs,src/remote/tests.rs,src/runtime/tests.rs,src/viewers/tests.rs,tests/common/mod.rs,tests/m1.rs,tests/macos_distribution.rs}; do
         substituteInPlace "$f" --replace-fail /var/tmp "$TMPDIR"
       done
 
@@ -148,8 +150,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeCheckInputs = [
+    # One installer test runs install.sh with the build's PATH.
+    curl
     git
     python3
+    # tests/macos_distribution.rs runs the macOS release scripts against
+    # stub tools; the scripts also call these.
+    jq
+    openssl
   ];
 
   # The Darwin sandbox blocks what several tests need, such as localhost
