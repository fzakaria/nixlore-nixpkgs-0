From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-xcb: build with guile 3
Date: Sun, 30 Aug 2026 00:44:52 +0000
Message-ID: <557863.patch.8e1a83260f12@nixpkgs.nixlore.dev>
In-Reply-To: <557863@nixpkgs.nixlore.dev>
References: <557863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557863/commits/8e1a83260f127f116ede92a2ce226988c8d8d1cc
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-xcb/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gu/guile-xcb/package.nix b/pkgs/by-name/gu/guile-xcb/package.nix
index a64596300840..88f7d2e76be0 100644
--- a/pkgs/by-name/gu/guile-xcb/package.nix
+++ b/pkgs/by-name/gu/guile-xcb/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  guile_2_2,
+  guile,
   pkg-config,
   texinfo,
 }:
@@ -22,19 +22,24 @@ stdenv.mkDerivation {
     hash = "sha256-zbIsEIPwNJ1YXMZTDw2DfzufC+IZWfcWgZHbuv7bhJs=";
   };
 
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "2.0 2.2" "2.0 2.2 3.0"
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
-    guile_2_2
+    guile
     pkg-config
     texinfo
   ];
   buildInputs = [
-    guile_2_2
+    guile
   ];
 
   configureFlags = [
-    "--with-guile-site-dir=$(out)/${guile_2_2.siteDir}"
-    "--with-guile-site-ccache-dir=$(out)/${guile_2_2.siteCcacheDir}"
+    "--with-guile-site-dir=$(out)/${guile.siteDir}"
+    "--with-guile-site-ccache-dir=$(out)/${guile.siteCcacheDir}"
   ];
 
   makeFlags = [
@@ -46,6 +51,6 @@ stdenv.mkDerivation {
     description = "XCB bindings for Guile";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
-    platforms = guile_2_2.meta.platforms;
+    platforms = guile.meta.platforms;
   };
 }
