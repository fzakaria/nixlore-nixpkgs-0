From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] shogihome: fix broken resource path on darwin
Date: Tue, 30 Sep 2025 13:02:02 +0000
Message-ID: <447475.patch.b6cbae329933@nixpkgs.nixlore.dev>
In-Reply-To: <447475@nixpkgs.nixlore.dev>
References: <447475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447475/commits/b6cbae329933bca65c9abe8568d51c53874016d6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d2358d770d1718d8b18752f72bd5dea96f6df9ed was regression for darwin

(cherry picked from commit 3a6dd565eda940ab85274675f62be27df48eb188)
---
 pkgs/by-name/sh/shogihome/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 29350606a492..c31fb8ac2cb5 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -35,8 +35,9 @@ buildNpmPackage (finalAttrs: {
 
     substituteInPlace .electron-builder.config.mjs \
       --replace-fail 'AppImage' 'dir'
-
-    # Workaround for https://github.com/electron/electron/issues/31121
+  ''
+  # Workaround for https://github.com/electron/electron/issues/31121
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace src/background/window/path.ts \
       --replace-fail 'process.resourcesPath' "'$out/share/lib/shogihome/resources'"
   '';
