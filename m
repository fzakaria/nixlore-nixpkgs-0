From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: 1.25.1 -> 1.26.0
Date: Mon, 29 Jun 2026 17:48:30 +0000
Message-ID: <536745.patch.8925d23eb129@nixpkgs.nixlore.dev>
In-Reply-To: <536745@nixpkgs.nixlore.dev>
References: <536745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536745/commits/8925d23eb1298e5e48f97e09e3adb22324393151
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starship/starship/compare/v1.25.1...v1.26.0

Changelog: https://github.com/starship/starship/releases/tag/v1.26.0
---
 pkgs/by-name/st/starship/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 18710639abd4..6185cb2f5979 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -8,17 +8,18 @@
   gitMinimal,
   nixosTests,
   buildPackages,
+  tzdata,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starship";
-  version = "1.25.1";
+  version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "starship";
     repo = "starship";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eIiBKsk27h42Lr1ecXeyQXfBbB73vgQRpD99fOuPGlE=";
+    hash = "sha256-pStNE8SMMVavL3ld6RO+5QQRJPXpqlU3asccS2tUoMQ=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -27,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  env.TZDIR = "${tzdata}/share/zoneinfo";
+
   postInstall = ''
     presetdir=$out/share/starship/presets/
     mkdir -p $presetdir
@@ -44,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
   );
 
-  cargoHash = "sha256-mHRlGMYSeLpPR50Gr/AJY/PN7hA4znL9URaz+sbBYAs=";
+  cargoHash = "sha256-IO/H75FKU3/2oAJ8AKerGujMDfun8w4fV7gETMxWOt0=";
 
   nativeCheckInputs = [
     gitMinimal
