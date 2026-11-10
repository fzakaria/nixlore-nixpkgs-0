From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] amazon-ec2-utils: 2.2.0 -> 2.3.0
Date: Tue, 10 Nov 2026 09:32:47 +0000
Message-ID: <586018.patch.815fd162d0ac@nixpkgs.nixlore.dev>
In-Reply-To: <586018@nixpkgs.nixlore.dev>
References: <586018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586018/commits/815fd162d0acb1e674a050b96e11b76226c54de8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/amazonlinux/amazon-ec2-utils/compare/v2.2.0...v2.3.0

- install the new ebsnvme tool; ebsnvme-id is now a symlink to it
- add gnused to ec2-metadata PATH, used by the new --path option

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/am/amazon-ec2-utils/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index 211acaf1ef27..68cad3a49030 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amazon-ec2-utils";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "amazonlinux";
     repo = "amazon-ec2-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-plTBh2LAXkYVSxN0IZJQuPr7QxD7+OAqHl/Zl8JPCmg=";
+    hash = "sha256-FrGYiZ7vhXNcCQa3iTb3X4UajqpnMyVD+uDekrJSCi8=";
   };
 
   strictDeps = true;
@@ -43,15 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     mkdir $out
 
-    for file in {ebsnvme-id,ec2-metadata,ec2nvme-nsid,ec2udev-vbd}; do
+    for file in {ebsnvme,ec2-metadata,ec2nvme-nsid,ec2udev-vbd}; do
       install -D -m 755 -t $out/bin "$file"
     done
+    cp -P ebsnvme-id $out/bin/
 
     wrapProgram $out/bin/ec2-metadata \
       --prefix PATH : ${
         lib.makeBinPath [
           coreutils
           curl
+          gnused
           util-linux
         ]
       }
@@ -96,7 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    $out/bin/ebsnvme-id --help
+    $out/bin/ebsnvme --help
+    $out/bin/ebsnvme-id --help 2>&1 | grep -q 'usage: ebsnvme-id id'
 
     runHook postInstallCheck
   '';
