From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ios: fix build on darwin
Date: Sat, 20 Sep 2025 10:17:43 +0000
Message-ID: <444589.patch.23cea282babb@nixpkgs.nixlore.dev>
In-Reply-To: <444589@nixpkgs.nixlore.dev>
References: <444589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444589/commits/23cea282babbe60caf9bfd08464932b5e8b2207d
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since e03feee6e00e6867b243a1138565a4d841e1c2cf, the package applies
patches to replace paths for Linux utilities. However, these are not
available for Darwin.
---
 pkgs/by-name/go/go-ios/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-ios/package.nix b/pkgs/by-name/go/go-ios/package.nix
index 7c23051c394a..65e818f74680 100644
--- a/pkgs/by-name/go/go-ios/package.nix
+++ b/pkgs/by-name/go/go-ios/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
@@ -27,7 +28,7 @@ buildGoModule rec {
     "restapi"
   ];
 
-  postPatch = ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace ncm/linux_commands.go \
       --replace-fail "ip " "${lib.getExe' iproute2 "ip"} "
 
