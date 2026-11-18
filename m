From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mplayer: do not use configureFlagsArray
Date: Wed, 18 Nov 2026 23:04:10 +0000
Message-ID: <590144.patch.a58049d0a5cc@nixpkgs.nixlore.dev>
In-Reply-To: <590144@nixpkgs.nixlore.dev>
References: <590144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590144/commits/a58049d0a5ccd22a2c5da4c13666233e1f887128
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs we can and should use configureFlags directly.
---
 pkgs/by-name/mp/mplayer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mplayer/package.nix b/pkgs/by-name/mp/mplayer/package.nix
index 03c5481b179e..a5e6600942bb 100644
--- a/pkgs/by-name/mp/mplayer/package.nix
+++ b/pkgs/by-name/mp/mplayer/package.nix
@@ -233,7 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = ''
-    configureFlagsArray+=(
+    configureFlags+=(
       "--cc=$CC"
       "--host-cc=$CC_FOR_BUILD"
       "--as=$AS"
