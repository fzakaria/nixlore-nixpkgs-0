From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] amazon-ec2-net-utils: replace `util-linux` with `util-linuxMinimal`
Date: Thu, 11 Sep 2025 06:16:31 +0000
Message-ID: <441975.patch.ff4383683528@nixpkgs.nixlore.dev>
In-Reply-To: <441975@nixpkgs.nixlore.dev>
References: <441975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441975/commits/ff4383683528d7bf3aa361f24b5f07b80b9b1367
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ec2-net-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
index 097824d5f2d7..7d2ec3384f2f 100644
--- a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
@@ -13,7 +13,7 @@
   nix-update-script,
   systemd,
   udevCheckHook,
-  util-linux,
+  util-linuxMinimal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
+    mkdir -p $out
 
     for file in bin/*.sh; do
       install -D -m 755 "$file" $out/bin/$(basename --suffix ".sh" "$file")
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
           gnused
           iproute2
           systemd
-          util-linux
+          util-linuxMinimal
         ]
       }
 
