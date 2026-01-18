From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] turntable: Rely on libglycin setup hook
Date: Sun, 18 Jan 2026 17:57:29 +0000
Message-ID: <481377.patch.93f86d1c5bba@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/93f86d1c5bbab2bc51c1e4d4ab052e04f2ce6932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for loaders discovery.
---
 pkgs/by-name/tu/turntable/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/tu/turntable/package.nix b/pkgs/by-name/tu/turntable/package.nix
index 21adc60d0958..7cb19fec3855 100644
--- a/pkgs/by-name/tu/turntable/package.nix
+++ b/pkgs/by-name/tu/turntable/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libglycin
     libglycin-gtk4
+    glycin-loaders
     glib-networking
   ];
 
@@ -60,12 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
-    )
-  '';
-
   meta = {
     description = "Scrobbles your music to multiple services with playback controls for MPRIS players";
     longDescription = ''
