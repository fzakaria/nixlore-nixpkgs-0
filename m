From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-preset-ai-words-ja: prune deps before install
Date: Fri, 23 Oct 2026 03:56:16 +0000
Message-ID: <577653.patch.e64f3f9f54e4@nixpkgs.nixlore.dev>
In-Reply-To: <577653@nixpkgs.nixlore.dev>
References: <577653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577653/commits/e64f3f9f54e4982abf1e735a283ea0034adf7bcb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~130mb on install
---
 pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
index 93cafd2703c8..316df7d8e0ae 100644
--- a/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
+++ b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    rm -rf node_modules
     pnpm install --offline --frozen-lockfile --ignore-scripts --prod
     mkdir -p $out/lib/node_modules/textlint-rule-preset-ai-words-ja
     cp -r lib node_modules package.json $out/lib/node_modules/textlint-rule-preset-ai-words-ja
