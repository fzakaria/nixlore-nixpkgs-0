From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: Add runtime dependencies
Date: Wed, 27 May 2026 07:12:59 +0000
Message-ID: <524707.patch.5fdc2252cfb9@nixpkgs.nixlore.dev>
In-Reply-To: <524707@nixpkgs.nixlore.dev>
References: <524707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524707/commits/5fdc2252cfb95e5ed9445fadf9009c0a8245a8dc
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When needed to update dependencies of certain ecosystems.
---
 pkgs/by-name/re/renovate/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 8c2dd9008831..28cb8953b107 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -100,6 +100,12 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r dist node_modules package.json renovate-schema.json $out/lib/node_modules/renovate
 
     makeWrapper "${lib.getExe nodejs}" "$out/bin/renovate" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nodejs_24
+          pnpm_10
+        ]
+      } \
       --add-flags "$out/lib/node_modules/renovate/dist/renovate.js"
     makeWrapper "${lib.getExe nodejs}" "$out/bin/renovate-config-validator" \
       --add-flags "$out/lib/node_modules/renovate/dist/config-validator.js"
