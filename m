From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fvwm3: enable auto-update
Date: Sat, 21 Nov 2026 21:08:02 +0000
Message-ID: <591476.patch.22a33c6ae2db@nixpkgs.nixlore.dev>
In-Reply-To: <591476@nixpkgs.nixlore.dev>
References: <591476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591476/commits/22a33c6ae2db7ee472fb7a67d7ed67128fcbfd7c
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fv/fvwm3/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 0a4bae0cfe83..8f0d0205d050 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -27,6 +27,7 @@
   libxslt,
   meson,
   ninja,
+  nix-update-script,
   perl,
   pkg-config,
   python3Packages,
@@ -107,6 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "http://fvwm.org";
     description = "Multiple large virtual desktop window manager - Version 3";
