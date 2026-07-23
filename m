From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] verifast: drop dependency on gtksourceview
Date: Thu, 23 Jul 2026 14:52:39 +0000
Message-ID: <544888.patch.e62a2a66746e@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/e62a2a66746e9c32b2a7bfb1f2a3753ff2e0687b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtksourceview does seem to be used upstream, but this is the gnome 2
version which is being removed from Nixpkgs. the package still builds
without it, and it seems like some components should be unaffected.
---
 pkgs/by-name/ve/verifast/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index 3f574610ed58..aae9e9377e61 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -11,7 +11,6 @@
   freetype,
   fontconfig,
   libxml2,
-  gnome2,
   darwin,
 }:
 
@@ -31,7 +30,7 @@ let
       freetype
       fontconfig
       libxml2
-      gnome2.gtksourceview
+      # gnome2.gtksourceview: was here and appeared used, but was removed from Nixpkgs.
     ]
     + ":${lib.getLib stdenv.cc.cc}/lib64:$out/libexec";
 
