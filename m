From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] tlottie: 0-unstable-2026-09-11 -> 1.0.6
Date: Fri, 09 Oct 2026 10:41:49 +0000
Message-ID: <572088.patch.d1d4d09ad08e@nixpkgs.nixlore.dev>
In-Reply-To: <572088@nixpkgs.nixlore.dev>
References: <572088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572088/commits/d1d4d09ad08ef7d17e50b41655c55e94db21c88e
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dkaraush/tlottie/compare/31f1b542f88e7b4be9a01e749920d857535fc715...v1.0.6
(cherry picked from commit e66bdc0ac0f6296ae3f76e7e00feb537bdc4df7e)
---
 pkgs/by-name/tl/tlottie/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tl/tlottie/package.nix b/pkgs/by-name/tl/tlottie/package.nix
index de0e931d2dee..4458f63a90d1 100644
--- a/pkgs/by-name/tl/tlottie/package.nix
+++ b/pkgs/by-name/tl/tlottie/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tlottie";
-  version = "0-unstable-2026-09-11";
+  version = "1.0.6";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dkaraush";
     repo = "tlottie";
-    rev = "31f1b542f88e7b4be9a01e749920d857535fc715";
-    hash = "sha256-JsRB0VfYTXgtgwape1i4TFeA7vFS3ckUu1Hr56KRe2w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WtYyyf7AL+jtYY368X26PTnKSBUSZ9+IZjod/T5Oceg=";
   };
 
-  cargoHash = "sha256-R/l5zMRB/2/a4Yf6toPBBvJ1SvebWsGeumwW9U6b7So=";
+  cargoHash = "sha256-ZICtOSL3BxNSrgHYir+GGb8vCEYCHZhZAjZMOIwQYE0=";
 
   buildFeatures = [ "c-api" ];
 
@@ -29,8 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   checkFlags = [
-    # called `Result::unwrap()` on an `Err` value: LimitExceeded(ParseMemory)
+    # Limit and budget tests that fail on Darwin due to allocator/budget margin differences
     "--skip=dos::renderer_rejects_generated_work_after_successful_parse"
+    "--skip=dos::animated_repeater_product_stays_bounded"
+    "--skip=dos::clipped_dashed_round_join_zigzag_stays_bounded"
+    "--skip=dos::compounding_repeaters_are_rejected"
+    "--skip=dos::nested_track_matte_target_surfaces_stay_bounded"
+    "--skip=dos::renderer_rejects_large_canvas_before_allocating_fallback"
   ];
 
   postInstall = ''
