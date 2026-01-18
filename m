From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] valent: Rely on libglycin setup hook
Date: Sun, 18 Jan 2026 17:57:30 +0000
Message-ID: <481377.patch.f0b96b949464@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/f0b96b94946494458945a7690f4722d2976cdb0b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for loaders discovery.
---
 pkgs/by-name/va/valent/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index a59479fe7267..4e8fee88a9cf 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     json-glib
     libadwaita
     libglycin
+    glycin-loaders
     libpeas2
     libphonenumber
     libportal-gtk4
@@ -69,12 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     tinysparql
   ];
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
-    )
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
