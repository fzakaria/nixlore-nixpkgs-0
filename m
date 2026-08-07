From: "MarkRijckenberg" <markrijckenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] hwall: Reintroduce __structuredAttrs in package.nix
Date: Fri, 07 Aug 2026 17:05:50 +0000
Message-ID: <550241.patch.5395b585de4c@nixpkgs.nixlore.dev>
In-Reply-To: <550241@nixpkgs.nixlore.dev>
References: <550241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550241/commits/5395b585de4c1295a3a5c9d5fe83fa51b109bc2f
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hw/hwall/package.nix b/pkgs/by-name/hw/hwall/package.nix
index fd641b10c85e..3d9b8a2818c0 100644
--- a/pkgs/by-name/hw/hwall/package.nix
+++ b/pkgs/by-name/hw/hwall/package.nix
@@ -10,8 +10,6 @@
   hicolor-icon-theme,
 }:
 
-__structuredAttrs = true;
-
 rustPlatform.buildRustPackage rec {
   pname = "hwall";
   version = "1.0.5";
@@ -25,6 +23,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-zQ4bbPV+ApX0Uq+BLLbqaCki9VZF1c5i8u160QBAAsY=";
 
+  __structuredAttrs = true;
+ 
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook4 # sets XDG_DATA_DIRS, GDK_PIXBUF_MODULE_FILE, GIO_EXTRA_MODULES
