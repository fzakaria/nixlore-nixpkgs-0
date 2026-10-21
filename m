From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktn-cli: Prune deps before installation
Date: Wed, 21 Oct 2026 03:54:26 +0000
Message-ID: <576669.patch.09f46f8ed0c6@nixpkgs.nixlore.dev>
In-Reply-To: <576669@nixpkgs.nixlore.dev>
References: <576669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576669/commits/09f46f8ed0c6ffb9fcfe0464e5cc2f7d8b273786
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves 300MB of derivation size.
---
 pkgs/by-name/cd/cdktn-cli/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdktn-cli/package.nix b/pkgs/by-name/cd/cdktn-cli/package.nix
index 4f2532cead61..279456a6df7d 100644
--- a/pkgs/by-name/cd/cdktn-cli/package.nix
+++ b/pkgs/by-name/cd/cdktn-cli/package.nix
@@ -122,7 +122,12 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    pnpm install --force --offline --production --ignore-scripts --shamefully-hoist --filter "cdktn-cli..."
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+    # pnpm install --force --offline --production --ignore-scripts --shamefully-hoist --filter "cdktn-cli..."
+
 
     mkdir -p "$out/lib/cdktn"
     cp -r node_modules packages package.json "$out/lib/cdktn/"
