From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopush-rs: 1.83.1 -> 1.86.0
Date: Tue, 10 Nov 2026 23:31:31 +0000
Message-ID: <586466.patch.d0eef8ae8478@nixpkgs.nixlore.dev>
In-Reply-To: <586466@nixpkgs.nixlore.dev>
References: <586466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586466/commits/d0eef8ae847898c8d74e41ed4558bbbd5b0a26d5
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopush-rs/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index c12ddca10699..e1368e2da699 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -47,7 +47,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "autopush";
-  version = "1.83.1";
+  version = "1.86.0";
 
   __structuredAttrs = true;
 
@@ -60,12 +60,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mozilla-services";
     repo = "autopush-rs";
     tag = finalAttrs.version;
-    hash = "sha256-T1FLDDAIU+YEdDRY11XzUvxKQS3ETqufDC7B4U5vyFk=";
+    hash = "sha256-7qK+pkW6/L5WaOln1EGgkIadHUfVU58As0PXMX8bMZQ=";
   };
 
   patches = [ ./0001-delete-acked-messages.patch ]; # See https://github.com/mozilla-services/autopush-rs/pull/1234
 
-  cargoHash = "sha256-a413jA5s6EcjwF6Jxf8Mnqxv4ULVwXRzpUTnLv2CkCg=";
+  cargoHash = "sha256-UAdDTy2zHJHFreqKp0njt/3Pml4K1ZFlhhi5SI4dHh8=";
 
   nativeBuildInputs = [
     pkg-config
@@ -84,9 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # by default only google bigtable is supported as a db
   buildNoDefaultFeatures = true;
   buildFeatures = [
-    "postgres"
-    "redis"
-    "reliable_report"
+    "enterprise"
   ];
 
   env = {
