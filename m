From: "Moritz Andrich" <moritz.rumpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] quarkus: Add a version verification test
Date: Sat, 28 Nov 2026 09:08:49 +0000
Message-ID: <594512.patch.ab3d8f154890@nixpkgs.nixlore.dev>
In-Reply-To: <594512@nixpkgs.nixlore.dev>
References: <594512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594512/commits/ab3d8f15489084e655675111d42f370cff4d6c71
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build script is a bit arcane, so this should give _some_ safety.
---
 pkgs/by-name/qu/quarkus/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index c527e6e4a25a..9ea13b362fb1 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   jdk,
   maven,
+  testers,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -60,6 +61,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     outputHash = "sha256-wp2G/byiCS6/qx4gtLs62d8bHbxCvBXsMSDteqxLVH0=";
   };
 
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
   preBuild = ''
     cp -R ${finalAttrs.finalPackage.mavenDependencies} "$TMPDIR/maven-repository"
     chmod -R u+w "$TMPDIR/maven-repository"
