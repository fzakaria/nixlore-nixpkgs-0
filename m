From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thin-provisioning-tools: fix cross compilation
Date: Fri, 16 Jan 2026 00:46:37 +0000
Message-ID: <480539.patch.cfd4fdebc24f@nixpkgs.nixlore.dev>
In-Reply-To: <480539@nixpkgs.nixlore.dev>
References: <480539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480539/commits/cfd4fdebc24fcaaac436812e1e77a9b6e49c1e7b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thin-provisioning-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thin-provisioning-tools/package.nix b/pkgs/by-name/th/thin-provisioning-tools/package.nix
index 5766f607bdd4..32a885c3f0b7 100644
--- a/pkgs/by-name/th/thin-provisioning-tools/package.nix
+++ b/pkgs/by-name/th/thin-provisioning-tools/package.nix
@@ -6,6 +6,7 @@
   lvm2,
   fetchFromGitHub,
   nixosTests,
+  pkgsBuildBuild,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "thin-provisioning-tools";
@@ -23,9 +24,8 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     lvm2
     udev
-  ];
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
+    pkgsBuildBuild.rustPlatform.bindgenHook
+    pkgsBuildBuild.stdenv.cc.libc
   ];
   buildInputs = [
     lvm2
