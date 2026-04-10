From: "halfwhey" <thehalfwhey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] obsidian-headless: remove lingering build directories
Date: Fri, 10 Apr 2026 01:15:09 +0000
Message-ID: <508487.patch.76bb735eff1b@nixpkgs.nixlore.dev>
In-Reply-To: <508487@nixpkgs.nixlore.dev>
References: <508487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487/commits/76bb735eff1bedbb1a3fec6f162c939710837272
X-GitHub-Login: halfwhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-headless/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
index 4de1289b051f..697ee2d3475d 100644
--- a/pkgs/by-name/ob/obsidian-headless/package.nix
+++ b/pkgs/by-name/ob/obsidian-headless/package.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     pushd node_modules/better-sqlite3
     npm run build-release --offline "--nodedir=${nodeSources}"
-    find build -type f -not -path 'build/Release/better_sqlite3.node' -delete
+    mv build/Release/better_sqlite3.node .
+    rm -rf build
+    mkdir -p build/Release
+    mv better_sqlite3.node build/Release/
     popd
 
     runHook postBuild
