From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] thelounge: clean up all napi temporary files
Date: Mon, 08 Sep 2025 22:42:52 +0000
Message-ID: <441323.patch.def4ca3411e8@nixpkgs.nixlore.dev>
In-Reply-To: <441323@nixpkgs.nixlore.dev>
References: <441323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441323/commits/def4ca3411e83bdd123130ec2c8c6e13a4fe5902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thelounge/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thelounge/package.nix b/pkgs/by-name/th/thelounge/package.nix
index d50efac6aedf..95a633300a37 100644
--- a/pkgs/by-name/th/thelounge/package.nix
+++ b/pkgs/by-name/th/thelounge/package.nix
@@ -78,9 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Build the sqlite3 package.
     npm_config_nodedir="${srcOnly nodejs}" npm_config_node_gyp="${buildPackages.nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" npm rebuild --verbose --sqlite=${sqlite.dev}
+  '';
 
-    # These files seemingly aren't needed, and also might not exist when the Darwin sandbox is disabled?
-    rm -rf node_modules/sqlite3/build-tmp-napi-v6/{Release/obj.target,node_sqlite3.target.mk}
+  postInstall = ''
+    rm -r $out/lib/node_modules/thelounge/node_modules/sqlite3/build/
   '';
 
   dontNpmPrune = true;
