From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] pragha: remove withLibsoup override option
Date: Sun, 07 Jun 2026 22:46:32 +0000
Message-ID: <529295.patch.f85c6a18a02e@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/f85c6a18a02e13be0b094dc019c8fe17fe89278b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The withLibsoup option brings in libsoup 2.4, which is insecure and being
removed, so we get rid of it.
---
 pkgs/by-name/pr/pragha/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
index c6acc17d9575..1a03d2059c1f 100644
--- a/pkgs/by-name/pr/pragha/package.nix
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -28,8 +28,6 @@
   withKeybinder ? false,
   libnotify,
   withLibnotify ? false,
-  libsoup_2_4,
-  withLibsoup ? false,
   libgudev,
   withGudev ? false, # experimental
   libmtp,
@@ -95,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withLibnotify libnotify
     ++ lib.optional withLastfm liblastfm-vambrose
     ++ lib.optional withGlyr glyr
-    ++ lib.optional withLibsoup libsoup_2_4
     ++ lib.optional withMtp libmtp
     ++ lib.optional withXfce4ui libxfce4ui
     ++ lib.optional withTotemPlParser totem-pl-parser
