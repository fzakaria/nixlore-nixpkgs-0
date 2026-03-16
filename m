From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] aws-c-s3: 0.8.7 -> 0.11.5
Date: Mon, 16 Mar 2026 21:13:14 +0000
Message-ID: <500516.patch.982a228d5c5c@nixpkgs.nixlore.dev>
In-Reply-To: <500516@nixpkgs.nixlore.dev>
References: <500516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500516/commits/982a228d5c5c4290f193b556163fd5a11a128fa0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-c-s3/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-s3/package.nix b/pkgs/by-name/aw/aws-c-s3/package.nix
index 9a732bf9237d..6d09cc3f3d91 100644
--- a/pkgs/by-name/aw/aws-c-s3/package.nix
+++ b/pkgs/by-name/aw/aws-c-s3/package.nix
@@ -17,13 +17,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-s3";
   # nixpkgs-update: no auto update
-  version = "0.8.7";
+  version = "0.11.5";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-s3";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8yUwgiZ50BiItapeg0zIc5vr0+OFHvzIRrwWH4lQFBM=";
+    hash = "sha256-/0zWzpWiowrFM5/j41QSp2xcTC0xK29+dId8ya/EYG8=";
   };
 
   nativeBuildInputs = [
@@ -45,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
+  # Tests require network access.
+  doCheck = false;
+
   passthru.tests = {
     inherit nix;
   };
@@ -52,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C99 library implementation for communicating with the S3 service";
     homepage = "https://github.com/awslabs/aws-c-s3";
+    changelog = "https://github.com/awslabs/aws-c-s3/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ r-burns ];
     mainProgram = "s3";
