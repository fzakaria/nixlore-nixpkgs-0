From: "Ladas552" <me@ladas552.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] norgolith: 0.4.0 -> 1.3.1
Date: Fri, 17 Jul 2026 20:28:09 +0000
Message-ID: <543045.patch.71d2424a685f@nixpkgs.nixlore.dev>
In-Reply-To: <543045@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045/commits/71d2424a685faa3461ed7fd6b762a4e7db61a0dc
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/norgolith/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/norgolith/package.nix b/pkgs/by-name/no/norgolith/package.nix
index 660174f8aa72..f71cf02bcd57 100644
--- a/pkgs/by-name/no/norgolith/package.nix
+++ b/pkgs/by-name/no/norgolith/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "norgolith";
-  version = "0.4.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "norgolith";
     repo = "core";
     tag = "norgolith-v${finalAttrs.version}";
-    hash = "sha256-K3Gg/8LKmxrHLzVUx4IF3nTxwl2PU7CrV5oZ8BwHo1U=";
+    hash = "sha256-R74IUEQ7XkeC/YeEhKTOTPwnhRwDh+nAbAOstc9PzFk=";
   };
 
-  cargoHash = "sha256-O3Sd0A9XhhtBUqwCDV2TVYAe9Q8Ir0j5YHX220AgTjc=";
+  cargoHash = "sha256-Zy8IhQq5Fdnv7CkkEFHV/wxedEAmd6OfKw7BWbRoA7w=";
 
   nativeBuildInputs = [
     pkg-config
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   useNextest = true;
+  buildAndTestSubdir = "core";
 
   env = {
     LIBGIT2_NO_VENDOR = true;
@@ -42,10 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "The monolithic Norg static site generator built with Rust";
-    homepage = "https://norgolith.amartin.beer";
-    changelog = "https://github.com/norgolith/core/releases/tag/v${finalAttrs.version}";
+    homepage = "https://norgolith.dev";
+    changelog = "https://github.com/norgolith/core/releases/tag/norgolith-v${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ Ladas552 ];
+    maintainers = [ lib.maintainers.Ladas552 ];
     mainProgram = "lith";
   };
 })
