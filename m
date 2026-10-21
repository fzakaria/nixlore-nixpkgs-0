From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] audiobookshelf: drop sqlite3 build artifacts
Date: Wed, 21 Oct 2026 06:58:41 +0000
Message-ID: <576710.patch.52e2f37395bf@nixpkgs.nixlore.dev>
In-Reply-To: <576710@nixpkgs.nixlore.dev>
References: <576710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576710/commits/52e2f37395bf27455cb06b78836dffe5ac351f9a
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index 42059da13c2c..e8b9bd7dd401 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -64,6 +64,13 @@ buildNpmPackage (finalAttrs: {
     "nixpkgs"
   ];
 
+  preInstall = ''
+    rm -r \
+      node_modules/sqlite3/{binding.gyp,deps,src} \
+      node_modules/sqlite3/build/{Makefile,binding.Makefile,config.gypi,node_sqlite3.target.mk} \
+      node_modules/sqlite3/build/Release/{.deps,obj.target}
+  '';
+
   installPhase = ''
     runHook preInstall
 
