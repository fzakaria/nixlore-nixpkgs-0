From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: fix cross compilation
Date: Fri, 27 Mar 2026 12:50:52 +0000
Message-ID: <504093.patch.4e279e4afbd2@nixpkgs.nixlore.dev>
In-Reply-To: <504093@nixpkgs.nixlore.dev>
References: <504093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504093/commits/4e279e4afbd238fdef354dc0c1d4d2129a4f3196
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-red/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index 8d34b98d578a..d85af08c4590 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -27,7 +27,7 @@ buildNpmPackage rec {
       packageDir = "packages/node_modules/node-red";
     in
     ''
-      ${lib.getExe jq} '. += {"bin": {"node-red": "${packageDir}/red.js", "node-red-pi": "${packageDir}/bin/node-red-pi"}}' package.json > package.json.tmp
+      jq '. += {"bin": {"node-red": "${packageDir}/red.js", "node-red-pi": "${packageDir}/bin/node-red-pi"}}' package.json > package.json.tmp
       mv package.json.tmp package.json
     '';
 
