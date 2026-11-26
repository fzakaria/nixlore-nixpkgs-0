From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bandwhich: use finalAttrs
Date: Thu, 26 Nov 2026 15:15:36 +0000
Message-ID: <593681.patch.40b839883c12@nixpkgs.nixlore.dev>
In-Reply-To: <593681@nixpkgs.nixlore.dev>
References: <593681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593681/commits/40b839883c12bc8d282aeda7919b0abcf6d6e6ff
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bandwhich/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bandwhich/package.nix b/pkgs/by-name/ba/bandwhich/package.nix
index d3ff5f1baf73..5cfe52a337da 100644
--- a/pkgs/by-name/ba/bandwhich/package.nix
+++ b/pkgs/by-name/ba/bandwhich/package.nix
@@ -7,14 +7,14 @@
 
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bandwhich";
   version = "0.23.1";
 
   src = fetchFromGitHub {
     owner = "imsnif";
     repo = "bandwhich";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-gXPX5drVXsfkssPMdhqIpFsYNSbelE9mKwO+nGEy4Qs=";
   };
 
@@ -46,11 +46,11 @@ rustPlatform.buildRustPackage rec {
       the background using reverse DNS on a best effort basis.
     '';
     homepage = "https://github.com/imsnif/bandwhich";
-    changelog = "https://github.com/imsnif/bandwhich/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/imsnif/bandwhich/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [
     ];
     platforms = lib.platforms.unix;
     mainProgram = "bandwhich";
   };
-}
+})
