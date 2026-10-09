From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resticprofile: 0.31.0 -> 0.33.1
Date: Fri, 09 Oct 2026 21:39:16 +0000
Message-ID: <572258.patch.52f021cc9205@nixpkgs.nixlore.dev>
In-Reply-To: <572258@nixpkgs.nixlore.dev>
References: <572258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572258/commits/52f021cc9205737d74c7ca34fd2bd7d0210ab337
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #477440

Co-authored-by: TomaSajt <62384384+TomaSajt@users.noreply.github.com>
Co-authored-by: dotlambda <github@dotlambda.de>
(cherry picked from commit 88667bcc2e0e9b4c5a8421190593c3eb6b2a446c)
---
 pkgs/by-name/re/resticprofile/package.nix | 25 +++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
index c8bab6c9c211..af5c5fe080cc 100644
--- a/pkgs/by-name/re/resticprofile/package.nix
+++ b/pkgs/by-name/re/resticprofile/package.nix
@@ -11,19 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "resticprofile";
-  version = "0.31.0";
+  version = "0.33.1";
 
   src = fetchFromGitHub {
     owner = "creativeprojects";
     repo = "resticprofile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ezelvyroQG1EW3SU63OVHJ/T4qjN5DRllvPIXnei1Z4=";
+    hash = "sha256-L6L1JfBa/nsrwtvIw2U++jIDLJTxxweqcXQ3SomtS1A=";
   };
 
   postPatch = ''
-    substituteInPlace schedule_jobs.go \
-        --replace-fail "os.Executable()" "\"$out/bin/resticprofile\", nil"
-
     substituteInPlace shell/command.go \
         --replace-fail '"bash"' '"${lib.getExe bash}"'
 
@@ -32,7 +29,7 @@ buildGoModule (finalAttrs: {
 
   '';
 
-  vendorHash = "sha256-M9S6F/Csz7HnOq8PSWjpENKm1704kVx9zDts1ieraTE=";
+  vendorHash = "sha256-dYzx27HtIME/mrtQrRg7064Ii20715FVYj5uw4Aian0=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
@@ -57,6 +54,15 @@ buildGoModule (finalAttrs: {
     rm util/tempdir_test.go # expects normal environment
   '';
 
+  checkFlags =
+    let
+      skippedTests = [
+        # mount: fusermount: exec: "fusermount": executable file not found in $PATH
+        "TestMemFS"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
   installPhase = ''
     runHook preInstall
 
@@ -85,7 +91,10 @@ buildGoModule (finalAttrs: {
       lgpl3 # bash shell completion
     ];
     mainProgram = "resticprofile";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
+      tomasajt
+      bbigras
+    ];
+    platforms = lib.platforms.unix;
   };
 })
