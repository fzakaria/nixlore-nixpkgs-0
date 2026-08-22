From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.skia-pathops: make patch unconditional
Date: Sat, 22 Aug 2026 21:50:27 +0000
Message-ID: <555518.patch.7478d9dbcebf@nixpkgs.nixlore.dev>
In-Reply-To: <555518@nixpkgs.nixlore.dev>
References: <555518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555518/commits/7478d9dbcebfbda2ad867b2c9ef8864b4de49e92
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skia-pathops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index 2d24093d81b1..356dfd9de585 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     hash = "sha256-S22EWfb0ppKCyyb8oMK7CzIcxYqb+cxleaUqOR7cAxk=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [
+  patches = [
     (fetchpatch2 {
       url = "https://salsa.debian.org/fonts-team/libskia/-/raw/6574ca599eab076a9cd5b8667f81aef0f67b3eeb/debian/patches/loong-build";
       stripLen = 1;
