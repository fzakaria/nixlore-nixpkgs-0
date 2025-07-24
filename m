From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] dmenu: allow setting options in nixpkgs.config
Date: Thu, 24 Jul 2025 02:08:08 +0000
Message-ID: <427942.patch.3762fddd15ef@nixpkgs.nixlore.dev>
In-Reply-To: <427942@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942/commits/3762fddd15ef00c7eb7897a8da1f5f209d914893
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added `extraLibs`, like st has
---
 pkgs/by-name/dm/dmenu/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 8479bf15d382..3a3694646cc5 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -9,8 +9,11 @@
   pkg-config,
   zlib,
   writeText,
-  conf ? null,
-  patches ? null,
+  # customization
+  config,
+  conf ? config.dmenu.conf or null,
+  extraLibs ? config.dmenu.extraLibs or [ ],
+  patches ? config.dmenu.patches or [ ],
   # update script dependencies
   gitUpdater,
 }:
@@ -31,7 +34,7 @@ stdenv.mkDerivation rec {
     libXinerama
     zlib
     libXft
-  ];
+  ] ++ extraLibs;
 
   inherit patches;
 
