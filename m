From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediathekview: set lib.platforms.linux
Date: Sat, 16 May 2026 23:39:30 +0000
Message-ID: <521125.patch.719f03815726@nixpkgs.nixlore.dev>
In-Reply-To: <521125@nixpkgs.nixlore.dev>
References: <521125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521125/commits/719f0381572669c7386e9765d3f36188ede6d6fb
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing on Darwin and the src fetchurl is hardcoded to
fetch a linux tarball.

This commit sets: `platforms = lib.platforms.linux` to prevent
those build failures.
---
 pkgs/by-name/me/mediathekview/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mediathekview/package.nix b/pkgs/by-name/me/mediathekview/package.nix
index 4f4ddc4f98c2..6786bca9d8af 100644
--- a/pkgs/by-name/me/mediathekview/package.nix
+++ b/pkgs/by-name/me/mediathekview/package.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "mediathek";
     maintainers = with lib.maintainers; [ makefu ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
