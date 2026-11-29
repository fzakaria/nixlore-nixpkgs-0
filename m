From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quarkdown: remove unnecessary version update postPatch step
Date: Sun, 29 Nov 2026 17:09:34 +0000
Message-ID: <595134.patch.df36f55dd473@nixpkgs.nixlore.dev>
In-Reply-To: <595134@nixpkgs.nixlore.dev>
References: <595134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595134/commits/df36f55dd47399f2e34715be6c93a788db4187ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e890f48fb06e5de599747556720ee75d4eb61d5)
---
 pkgs/by-name/qu/quarkdown/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
index 52543d4cf10a..ab8e5d531717 100644
--- a/pkgs/by-name/qu/quarkdown/package.nix
+++ b/pkgs/by-name/qu/quarkdown/package.nix
@@ -39,9 +39,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    # Upstream's v2.8.0 tag still has the previous release's version
-    substituteInPlace version.txt --replace-quiet "2.6.4" "${finalAttrs.version}"
-
     # Skip downloadSass from and "download" it ourselves
     # due to https://github.com/EtienneMiret/sass-gradle-plugin
     SASS_INSTALL_DIR=".gradle/sass/quarkdown-html/${dart-sass.version}/dart-sass"
