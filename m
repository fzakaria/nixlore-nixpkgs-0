From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gts: enable structuredAttrs, use --replace-fail
Date: Thu, 12 Nov 2026 18:00:09 +0000
Message-ID: <587287.patch.a8c1aab1eac5@nixpkgs.nixlore.dev>
In-Reply-To: <587287@nixpkgs.nixlore.dev>
References: <587287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587287/commits/a8c1aab1eac5e78c56c5b87d677b8b901110cf49
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gts/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gts/package.nix b/pkgs/by-name/gt/gts/package.nix
index 19394349e54b..8c83ffc2f714 100644
--- a/pkgs/by-name/gt/gts/package.nix
+++ b/pkgs/by-name/gt/gts/package.nix
@@ -52,9 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     make clean
     popd
 
-    substituteInPlace src/Makefile --replace "./predicates_init" "./predicates_init_build"
+    substituteInPlace src/Makefile --replace-fail "./predicates_init" "./predicates_init_build"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gts.sourceforge.net/";
     license = lib.licenses.lgpl2Plus;
