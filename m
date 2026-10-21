From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] audiobookshelf: remove type declarations, source maps, and .bin
Date: Wed, 21 Oct 2026 06:58:43 +0000
Message-ID: <576710.patch.ea4e0ce60fbe@nixpkgs.nixlore.dev>
In-Reply-To: <576710@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710/commits/ea4e0ce60fbed041dbd275885cf1fde22149fa5d
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 33b36061e557..6768adcf4bf3 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -69,9 +69,14 @@ buildNpmPackage (finalAttrs: {
 
   preInstall = ''
     rm -r \
+      node_modules/{.bin,@types} \
       node_modules/sqlite3/{binding.gyp,deps,src} \
       node_modules/sqlite3/build/{Makefile,binding.Makefile,config.gypi,node_sqlite3.target.mk} \
       node_modules/sqlite3/build/Release/{.deps,obj.target}
+
+    shopt -s globstar
+    rm node_modules/**/*.{map,ts,mts,cts}
+    shopt -u globstar
   '';
 
   installPhase = ''
