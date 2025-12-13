From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] xf86videovoodoo: don't mark as broken anymore
Date: Sat, 13 Dec 2025 00:43:40 +0000
Message-ID: <470311.patch.41d71fe60447@nixpkgs.nixlore.dev>
In-Reply-To: <470311@nixpkgs.nixlore.dev>
References: <470311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470311/commits/41d71fe60447279685972ebd171e2171fe0d4d8d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it compiles
---
 pkgs/servers/x11/xorg/overrides.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 7ea760636ade..efbb79066892 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -251,13 +251,6 @@ self: super:
     };
   });
 
-  # Obsolete drivers that don't compile anymore.
-  xf86videovoodoo = super.xf86videovoodoo.overrideAttrs (attrs: {
-    meta = attrs.meta // {
-      broken = true;
-    };
-  });
-
   xf86videoomap = super.xf86videoomap.overrideAttrs (attrs: {
     env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=format-overflow" ];
   });
