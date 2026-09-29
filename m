From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] shairport-sync: allow disabling patch to use session bus
Date: Tue, 29 Sep 2026 03:02:41 +0000
Message-ID: <568092.patch.f70c204c1db6@nixpkgs.nixlore.dev>
In-Reply-To: <568092@nixpkgs.nixlore.dev>
References: <568092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568092/commits/f70c204c1db6bf272d7b23218fecaa131e9fce8e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8e2b10383e17ceb6eef354abd54383db63fe6bc)
---
 pkgs/by-name/sh/shairport-sync/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 6451c02c06bc..0bd0edc007fb 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -46,6 +46,9 @@
   enableConvolution ? true,
   enableLibdaemon ? false,
   enableTinySVCmDNS ? true,
+
+  # Enabling session bus support disables system bus support
+  enableSessionBus ? true,
 }:
 
 let
@@ -104,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ optional stdenv.hostPlatform.isLinux glib;
 
-  postPatch = ''
+  postPatch = lib.optionalString enableSessionBus ''
     sed -i -e 's/G_BUS_TYPE_SYSTEM/G_BUS_TYPE_SESSION/g' dbus-service.c
     sed -i -e 's/G_BUS_TYPE_SYSTEM/G_BUS_TYPE_SESSION/g' mpris-service.c
   '';
