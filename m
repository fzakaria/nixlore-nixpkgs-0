From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] star-history: fix build with system aws-lc
Date: Tue, 10 Nov 2026 20:54:46 +0000
Message-ID: <586390.patch.e9b169a4d867@nixpkgs.nixlore.dev>
In-Reply-To: <586390@nixpkgs.nixlore.dev>
References: <586390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586390/commits/e9b169a4d8673f5cba2b10314506498bd2bb1303
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star-history/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/star-history/package.nix b/pkgs/by-name/st/star-history/package.nix
index cdc5e9d01d5a..0f3d45382ff6 100644
--- a/pkgs/by-name/st/star-history/package.nix
+++ b/pkgs/by-name/st/star-history/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   pkg-config,
   openssl,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,7 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   meta = {
     description = "Command line program to generate a graph showing number of GitHub stars of a user, org or repo over time";
