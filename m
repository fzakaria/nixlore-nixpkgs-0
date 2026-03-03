From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeblocks: pin boost to fix build
Date: Tue, 03 Mar 2026 04:27:54 +0000
Message-ID: <496084.patch.e8710697fb5a@nixpkgs.nixlore.dev>
In-Reply-To: <496084@nixpkgs.nixlore.dev>
References: <496084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496084/commits/e8710697fb5abe92ff0e76ba210a33fb2b087d64
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeblocks/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codeblocks/package.nix b/pkgs/by-name/co/codeblocks/package.nix
index ef647155ab38..0eb919a37034 100644
--- a/pkgs/by-name/co/codeblocks/package.nix
+++ b/pkgs/by-name/co/codeblocks/package.nix
@@ -10,10 +10,12 @@
   gtk3,
   contribPlugins ? false,
   hunspell,
-  boost,
+  boost187,
   wrapGAppsHook3,
 }:
-
+let
+  boost' = boost187;
+in
 stdenv.mkDerivation rec {
   name = "${pname}-${lib.optionalString contribPlugins "full-"}${version}";
   pname = "codeblocks";
@@ -37,7 +39,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals contribPlugins [
     hunspell
-    boost
+    boost'
   ];
 
   enableParallelBuilding = true;
@@ -56,7 +58,7 @@ stdenv.mkDerivation rec {
       "--with-contrib-plugins=all,-FileManager"
       + lib.optionalString stdenv.hostPlatform.isDarwin ",-NassiShneiderman"
     )
-    "--with-boost-libdir=${boost}/lib"
+    "--with-boost-libdir=${boost'}/lib"
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
