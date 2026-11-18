From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmenu: do not use makeFlagsArray
Date: Wed, 18 Nov 2026 19:30:23 +0000
Message-ID: <590035.patch.c20c7f9e5048@nixpkgs.nixlore.dev>
In-Reply-To: <590035@nixpkgs.nixlore.dev>
References: <590035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590035/commits/c20c7f9e5048500151ee857a55e9ab4efc3dd00c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs, makeFlags is the (only) array that should be used.
---
 pkgs/by-name/dm/dmenu/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 4a51601f3235..4d0fb2407432 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -51,12 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
       ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
     '';
 
-  preConfigure = ''
-    makeFlagsArray+=(
-      PREFIX="$out"
-      CC="$CC"
-    )
-  '';
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "CC:=$(CC)"
+  ];
 
   passthru.updateScript = gitUpdater { url = "git://git.suckless.org/dmenu"; };
 
