From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-language-server: prune deps before install
Date: Fri, 23 Oct 2026 03:45:03 +0000
Message-ID: <577649.patch.7dc26f6835bd@nixpkgs.nixlore.dev>
In-Reply-To: <577649@nixpkgs.nixlore.dev>
References: <577649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577649/commits/7dc26f6835bd7ec6aceb72cdcdc8066a06fb54b5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~70mb on install
---
 pkgs/by-name/sv/svelte-language-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
index 01bcc8b436c9..6805d90d319f 100644
--- a/pkgs/by-name/sv/svelte-language-server/package.nix
+++ b/pkgs/by-name/sv/svelte-language-server/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    rm -rf node_modules packages/*/node_modules
     pnpm install --filter=svelte-language-server... --prod --frozen-lockfile --offline --force --ignore-scripts
     mkdir -p $out/lib/node_modules/svelte-language-server/
     mkdir -p $out/bin
