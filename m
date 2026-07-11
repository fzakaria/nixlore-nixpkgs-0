From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mate-power-manager: Fix backlight-helper polkit popup
Date: Sat, 11 Jul 2026 12:14:29 +0000
Message-ID: <540734.patch.b27618bc1e63@nixpkgs.nixlore.dev>
In-Reply-To: <540734@nixpkgs.nixlore.dev>
References: <540734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540734/commits/b27618bc1e638e418d19317111a54a2bef0fbbc8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as 4d9714d7c9e07f5f.
---
 pkgs/by-name/ma/mate-power-manager/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mate-power-manager/package.nix b/pkgs/by-name/ma/mate-power-manager/package.nix
index 9f67b36f661b..a46e9e41daee 100644
--- a/pkgs/by-name/ma/mate-power-manager/package.nix
+++ b/pkgs/by-name/ma/mate-power-manager/package.nix
@@ -56,7 +56,16 @@ stdenv.mkDerivation (finalAttrs: {
     mate-panel
   ];
 
-  configureFlags = [ "--enable-applets" ];
+  configureFlags = [
+    "--enable-applets"
+    "--sbindir=$(out)/bin"
+  ];
+
+  postPatch = ''
+    # Fixes polkit popup after `nixos-rebuild switch`.
+    substituteInPlace src/gpm-brightness.c \
+      --replace-fail 'SBINDIR "/mate-power-backlight-helper' '"/run/current-system/sw/bin/mate-power-backlight-helper'
+  '';
 
   enableParallelBuilding = true;
 
