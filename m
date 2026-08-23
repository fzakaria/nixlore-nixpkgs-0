From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-xcb: fix version; enable strictDeps, structuredAttrs
Date: Sun, 23 Aug 2026 02:37:42 +0000
Message-ID: <555591.patch.8fecff8aa456@nixpkgs.nixlore.dev>
In-Reply-To: <555591@nixpkgs.nixlore.dev>
References: <555591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555591/commits/8fecff8aa456c13272cd859659490c6cea8ef013
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-xcb/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-xcb/package.nix b/pkgs/by-name/gu/guile-xcb/package.nix
index 26f83441f1b9..a64596300840 100644
--- a/pkgs/by-name/gu/guile-xcb/package.nix
+++ b/pkgs/by-name/gu/guile-xcb/package.nix
@@ -10,7 +10,10 @@
 
 stdenv.mkDerivation {
   pname = "guile-xcb";
-  version = "unstable-2017-05-29";
+  version = "1.3-unstable-2017-05-28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mwitmer";
@@ -21,11 +24,12 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoreconfHook
+    guile_2_2
     pkg-config
+    texinfo
   ];
   buildInputs = [
     guile_2_2
-    texinfo
   ];
 
   configureFlags = [
