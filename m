From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: match default font path in nixos
Date: Thu, 13 Aug 2026 11:48:41 +0000
Message-ID: <552263.patch.e63ec81538bf@nixpkgs.nixlore.dev>
In-Reply-To: <552263@nixpkgs.nixlore.dev>
References: <552263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552263/commits/e63ec81538bfb2175aebc57d1886618a268d7b55
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids rebuilding `xwayland` on NixOS when
`fonts.fontDir.enable = true` - usually due to Flatpak. Systems without
this directory should be unaffected as it was already empty by default
---
 pkgs/by-name/xw/xwayland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index b608821cbfc5..29a1e36dd063 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -50,7 +50,7 @@
   xorgproto,
   xtrans,
   zlib,
-  defaultFontPath ? "",
+  defaultFontPath ? "/run/current-system/sw/share/X11/fonts",
   gitUpdater,
 }:
 
