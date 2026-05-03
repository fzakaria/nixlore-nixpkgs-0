From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] antora-lunr-extension: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:49 +0000
Message-ID: <516135.patch.dab294ad52a3@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/dab294ad52a3ea19f3eefa736ff3ef66d56bde13
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antora-lunr-extension/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antora-lunr-extension/package.nix b/pkgs/by-name/an/antora-lunr-extension/package.nix
index b0ed88129957..2b1420e8c90b 100644
--- a/pkgs/by-name/an/antora-lunr-extension/package.nix
+++ b/pkgs/by-name/an/antora-lunr-extension/package.nix
@@ -20,7 +20,7 @@ buildNpmPackage rec {
 
   # Prevent tests from failing because they are fetching data at runtime.
   postPatch = ''
-    substituteInPlace package.json --replace '"_mocha"' '""'
+    substituteInPlace package.json --replace-fail '"_mocha"' '""'
   '';
 
   # Pointing $out to $out/lib/node_modules/@antora/lunr-extension simplifies
