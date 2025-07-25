From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: fixup build on darwin
Date: Fri, 25 Jul 2025 12:08:41 +0000
Message-ID: <428295.patch.a7549048d965@nixpkgs.nixlore.dev>
In-Reply-To: <428295@nixpkgs.nixlore.dev>
References: <428295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428295/commits/a7549048d965b8af80091196c054aeb3245ddf4c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxkbcommon_8/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index c776aa0ab9fb..399194e391ff 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -51,9 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     bison
     doxygen
-    xorg.xvfb
   ]
+  ++ lib.optional stdenv.isLinux xorg.xvfb
   ++ lib.optional withWaylandTools wayland-scanner;
+
   buildInputs = [
     xkeyboard_config
     libxcb
@@ -73,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Denable-wayland=${lib.boolToString withWaylandTools}"
   ];
 
-  doCheck = true;
+  doCheck = stdenv.isLinux; # TODO: disable just a part of the tests
   preCheck = ''
     patchShebangs ../test/
   '';
