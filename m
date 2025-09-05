From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttfautohint: fix build on darwin
Date: Fri, 05 Sep 2025 07:35:44 +0000
Message-ID: <440348.patch.31d3212492fa@nixpkgs.nixlore.dev>
In-Reply-To: <440348@nixpkgs.nixlore.dev>
References: <440348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440348/commits/31d3212492fa37cba38ca32049621d3c1a5609f0
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ttfautohint/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/ttfautohint/default.nix b/pkgs/tools/misc/ttfautohint/default.nix
index ae01868bb405..4b9c579ba8fc 100644
--- a/pkgs/tools/misc/ttfautohint/default.nix
+++ b/pkgs/tools/misc/ttfautohint/default.nix
@@ -25,18 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
       echo "${finalAttrs.version}" > VERSION
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      echo '#define VERSION "${finalAttrs.version}"' > version
+      substituteInPlace configure --replace-fail "macx-g++" "macx-clang"
     '';
 
-  postAutoreconf = ''
-    substituteInPlace configure --replace-fail "macx-g++" "macx-clang"
-  '';
-
   nativeBuildInputs = [
     pkg-config
-    autoreconfHook
     perl
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoreconfHook ]
   ++ lib.optionals enableGUI [ libsForQt5.qt5.wrapQtAppsHook ];
 
   buildInputs = [
