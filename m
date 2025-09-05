From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] part-db: migrate to buildComposerProject2
Date: Fri, 05 Sep 2025 10:42:56 +0000
Message-ID: <440385.patch.f28ce36bfb25@nixpkgs.nixlore.dev>
In-Reply-To: <440385@nixpkgs.nixlore.dev>
References: <440385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440385/commits/f28ce36bfb258ae3a565bbcadf4a98592e56b00b
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/part-db/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
index 1d00c12f4228..3a578ff7c029 100644
--- a/pkgs/by-name/pa/part-db/package.nix
+++ b/pkgs/by-name/pa/part-db/package.nix
@@ -16,7 +16,7 @@ let
   pname = "part-db";
   version = "1.14.5";
 
-  srcWithVendor = php.buildComposerProject ({
+  srcWithVendor = php.buildComposerProject2 ({
     inherit pname version;
 
     src = fetchFromGitHub {
@@ -40,15 +40,17 @@ let
       );
     };
 
-    vendorHash = "sha256-PJtm/3Vdm2zomUklVMKlDAe/vziJN4e+JNNf/u8N3B4=";
+    vendorHash = "sha256-k47f6SSsQvNfhSIvNYfh+lEs9mVS3bxcVeqbKn5XjrY=";
 
     composerNoPlugins = false;
 
     postInstall = ''
+      chmod -R u+w $out/share
       mv "$out"/share/php/part-db/* $out/
       mv "$out"/share/php/part-db/.* $out/
       cd $out/
       php -d memory_limit=256M bin/console cache:warmup
+      rm -rf "$out/share"
     '';
   });
 in
