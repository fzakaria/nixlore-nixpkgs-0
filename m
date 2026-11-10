From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] amazon-ec2-utils: modernize
Date: Tue, 10 Nov 2026 09:32:49 +0000
Message-ID: <586018.patch.25cd4e782481@nixpkgs.nixlore.dev>
In-Reply-To: <586018@nixpkgs.nixlore.dev>
References: <586018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586018/commits/25cd4e782481e02a3b30bb3492f8cbca86cb661c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable __structuredAttrs
- move udev rules substitutions to postPatch
- simplify installPhase and add missing runHook calls
- move udevCheckHook to nativeInstallCheckInputs

The read-ahead udev rule now calls gawk instead of its awk alias.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/am/amazon-ec2-utils/package.nix | 44 ++++++++++----------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index b64a4a4e5062..7a8fff173925 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -20,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "amazon-ec2-utils";
   version = "2.3.0";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "amazonlinux";
     repo = "amazon-ec2-utils";
@@ -27,12 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FrGYiZ7vhXNcCQa3iTb3X4UajqpnMyVD+uDekrJSCi8=";
   };
 
-  strictDeps = true;
+  postPatch = ''
+    substituteInPlace {51-ec2-hvm-devices,70-ec2-nvme-devices}.rules \
+      --replace-fail /usr/sbin $out/bin
+
+    substituteInPlace 53-ec2-read-ahead-kb.rules \
+      --replace-fail /bin/awk ${lib.getExe gawk}
+  '';
 
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
-    udevCheckHook
   ];
 
   buildInputs = [
@@ -41,13 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    mkdir $out
+    runHook preInstall
 
-    for file in {ebsnvme,ec2-metadata,ec2nvme-nsid,ec2udev-vbd}; do
-      install -D -m 755 -t $out/bin "$file"
-    done
+    install -Dm755 -t $out/bin ebsnvme ec2-metadata ec2nvme-nsid ec2udev-vbd
     cp -P ebsnvme-id $out/bin/
 
+    install -Dm644 -t $out/lib/udev/rules.d *.rules
+
     wrapProgram $out/bin/ec2-metadata \
       --prefix PATH : ${
         lib.makeBinPath [
@@ -66,26 +79,15 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }
 
-    for file in *.rules; do
-      install -D -m 644 -t $out/lib/udev/rules.d "$file"
-    done
-
-    substituteInPlace $out/lib/udev/rules.d/{51-ec2-hvm-devices,70-ec2-nvme-devices}.rules \
-      --replace-fail /usr/sbin $out/bin
-
-    substituteInPlace $out/lib/udev/rules.d/53-ec2-read-ahead-kb.rules \
-      --replace-fail /bin/awk ${gawk}/bin/awk
-
     installManPage doc/*.8
-  '';
 
-  outputs = [
-    "out"
-    "man"
-  ];
+    runHook postInstall
+  '';
 
   doInstallCheck = true;
 
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
   # We can't run `ec2-metadata` since it calls IMDS even with `--help`.
   installCheckPhase = ''
     runHook preInstallCheck
