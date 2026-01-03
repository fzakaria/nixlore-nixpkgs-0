From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uutils-diffutils: 0.4.2 -> 0.5.0
Date: Sat, 03 Jan 2026 13:57:52 +0000
Message-ID: <476602.patch.4acf066ddfb9@nixpkgs.nixlore.dev>
In-Reply-To: <476602@nixpkgs.nixlore.dev>
References: <476602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476602/commits/4acf066ddfb9e6136d1a5bf1b3ef94fafb4c2bb7
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/uutils/diffutils/releases/tag/v0.5.0
Diff: https://github.com/uutils/diffutils/compare/v0.4.2...v0.5.0
---
 pkgs/by-name/uu/uutils-diffutils/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
index 5935d7a9ce95..46eb979f6d15 100644
--- a/pkgs/by-name/uu/uutils-diffutils/package.nix
+++ b/pkgs/by-name/uu/uutils-diffutils/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-diffutils";
-  version = "0.4.2";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "diffutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IAgrCkhUC2Tkh+OM1lorpmD0GpsHUauLgU0KcmsvKb4=";
+    hash = "sha256-YZAa4A5fvW8BcaZn4xSVbSnzyoAaKKqBzpFOjnSRnc4=";
   };
 
-  cargoHash = "sha256-SiZIp0rJXl0ZqKaxLPtV1nypxSqKXW+NoFLxCVpW4OY=";
+  cargoHash = "sha256-jX3uuUopNaVi+XNskBUPzITlJrsVkXWR8LP7PTuwMm8=";
 
   checkFlags = [
     # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
@@ -25,6 +25,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=ed_diff::tests::test_permutations_empty_lines"
   ];
 
+  postInstall = ''
+    ln -s $out/bin/diffutils $out/bin/cmp
+    ln -s $out/bin/diffutils $out/bin/diff
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
