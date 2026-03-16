From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] aws-checksums: 0.2.7 -> 0.2.10
Date: Mon, 16 Mar 2026 21:13:15 +0000
Message-ID: <500516.patch.5e0a56a1a997@nixpkgs.nixlore.dev>
In-Reply-To: <500516@nixpkgs.nixlore.dev>
References: <500516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500516/commits/5e0a56a1a9974f52ea5480cfa56d0895935a6c26
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-checksums/compare/v0.2.7...v0.2.10
---
 pkgs/by-name/aw/aws-checksums/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-checksums/package.nix b/pkgs/by-name/aw/aws-checksums/package.nix
index 9ae804c87e13..f9c5c7307e36 100644
--- a/pkgs/by-name/aw/aws-checksums/package.nix
+++ b/pkgs/by-name/aw/aws-checksums/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-checksums";
   # nixpkgs-update: no auto update
-  version = "0.2.7";
+  version = "0.2.10";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-checksums";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dYDTDWZJJ0JlvkMfLS376uUt5QzSmbV0UNRC4aq35TY=";
+    sha256 = "sha256-oXH2okNrWm19i0zfE9w5/kCkzkd8RPXZk5P5Q8HCnRM=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
+  doCheck = true;
+
   passthru.tests = {
     inherit nix;
   };
@@ -34,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "HW accelerated CRC32c and CRC32";
     homepage = "https://github.com/awslabs/aws-checksums";
+    changelog = "https://github.com/awslabs/aws-checksums/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = [ ];
