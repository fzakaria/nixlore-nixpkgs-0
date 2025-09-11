From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] amazon-ec2-utils: add missing phase hooks
Date: Thu, 11 Sep 2025 06:12:42 +0000
Message-ID: <441974.patch.42f210235419@nixpkgs.nixlore.dev>
In-Reply-To: <441974@nixpkgs.nixlore.dev>
References: <441974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441974/commits/42f210235419ee0950f663e8ca8f174d76f32eb4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ec2-utils/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index 0f31a1b4e8d7..d293d3a0d775 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -41,7 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    mkdir $out
+    runHook preInstall
+
+    mkdir -p $out
 
     for file in {ebsnvme-id,ec2-metadata,ec2nvme-nsid,ec2udev-vbd}; do
       install -D -m 755 -t $out/bin "$file"
@@ -83,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /bin/awk ${gawk}/bin/awk
 
     installManPage doc/*.8
+
+    runHook postInstall
   '';
 
   outputs = [
