From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frotz: enable structuredAttrs
Date: Mon, 23 Nov 2026 16:18:56 +0000
Message-ID: <592179.patch.d2155fd36db5@nixpkgs.nixlore.dev>
In-Reply-To: <592179@nixpkgs.nixlore.dev>
References: <592179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592179/commits/d2155fd36db567c053034b8d9ac514ba909640f2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frotz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frotz/package.nix b/pkgs/by-name/fr/frotz/package.nix
index f78b72dc3ade..1a54ee74bb60 100644
--- a/pkgs/by-name/fr/frotz/package.nix
+++ b/pkgs/by-name/fr/frotz/package.nix
@@ -73,14 +73,14 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     "HOMEBREW_PREFIX=/var/empty"
+    "CURSES_CONFIG=$PKG_CONFIG ncurses"
   ];
-  preConfigure = ''
-    makeFlagsArray+=(CURSES_CONFIG="$PKG_CONFIG ncurses")
-  '';
 
   buildFlags = [ frontend ];
   installTargets = if frontend == "ncurses" then "install-frotz" else "install-${frontend}";
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://davidgriffith.gitlab.io/frotz/";
     changelog = "https://gitlab.com/DavidGriffith/frotz/-/raw/${finalAttrs.version}/ChangeLog";
