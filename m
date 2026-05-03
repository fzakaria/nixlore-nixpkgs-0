From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] apbs: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:51 +0000
Message-ID: <516135.patch.157869e10d84@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/157869e10d849498fca3abeaae14979b24d1df5d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apbs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apbs/package.nix b/pkgs/by-name/ap/apbs/package.nix
index 4a7a06f18292..5a85304472e8 100644
--- a/pkgs/by-name/ap/apbs/package.nix
+++ b/pkgs/by-name/ap/apbs/package.nix
@@ -67,12 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # ImportFETK.cmake downloads source and builds fetk
     substituteInPlace CMakeLists.txt \
-      --replace "include(ImportFETK)" "" \
-      --replace 'import_fetk(''${FETK_VERSION})' ""
+      --replace-fail "include(ImportFETK)" "" \
+      --replace-fail 'import_fetk(''${FETK_VERSION})' ""
 
     # U was removed in python 3.11 because it had no effect
     substituteInPlace tools/manip/inputgen.py \
-      --replace '"rU"' '"r"'
+      --replace-fail '"rU"' '"r"'
   '';
 
   nativeBuildInputs = [
