From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] amazon-ec2-utils: move the Python tools to a tools output
Date: Thu, 19 Nov 2026 10:13:01 +0000
Message-ID: <590319.patch.2f9d27f8f75f@nixpkgs.nixlore.dev>
In-Reply-To: <590319@nixpkgs.nixlore.dev>
References: <590319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590319/commits/2f9d27f8f75f541e43fe13775176ff20f8502b09
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udev rules no longer pull in Python. Installing the package still
puts the tools on PATH.

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/am/amazon-ec2-utils/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index 1f3ffb83bdd8..e4dd035de193 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+    "tools"
     "man"
   ];
 
@@ -63,8 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 -t $out/bin ebsnvme ec2-metadata ec2nvme-nsid ec2udev-vbd
-    cp -P ebsnvme-id $out/bin/
+    install -Dm755 -t $out/bin ec2-metadata ec2nvme-nsid ec2udev-vbd
     install -Dm755 ${
       replaceVars ./ebsnvme-bdev.sh {
         logger = lib.getExe' util-linux "logger";
@@ -72,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
         timeout = lib.getExe' coreutils "timeout";
       }
     } $out/bin/ebsnvme-bdev
+    install -Dm755 -t $tools/bin ebsnvme
+    cp -P ebsnvme-id $tools/bin/
 
     install -Dm644 -t $out/lib/udev/rules.d *.rules
 
@@ -106,8 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    $out/bin/ebsnvme --help
-    $out/bin/ebsnvme-id --help 2>&1 | grep -q 'usage: ebsnvme-id id'
+    $tools/bin/ebsnvme --help
+    $tools/bin/ebsnvme-id --help 2>&1 | grep -q 'usage: ebsnvme-id id'
 
     ${lib.optionalString buildPackages.shellcheck-minimal.compiler.bootstrapAvailable "${lib.getExe buildPackages.shellcheck-minimal} $out/bin/ebsnvme-bdev"}
 
@@ -148,6 +150,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    outputsToInstall = [
+      "out"
+      "tools"
+      "man"
+    ];
     description = "Contains a set of utilities and settings for Linux deployments in EC2";
     homepage = "https://github.com/amazonlinux/amazon-ec2-utils";
     license = lib.licenses.mit;
