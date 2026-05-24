From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/85] openclaw: expose npm via wrapper PATH
Date: Sun, 24 May 2026 16:41:21 +0000
Message-ID: <523674.patch.442ffac758d9@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/442ffac758d9c0a4ed76d33a655758b7be0c15bc
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/op/openclaw/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 1099ce08eaa1..cd03eb7c7f17 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -85,7 +85,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeWrapper ${lib.getExe nodejs_22} $out/bin/openclaw \
       --add-flags "$libdir/dist/index.js" \
-      --set NODE_PATH "$libdir/node_modules"
+      --set NODE_PATH "$libdir/node_modules" \
+      --prefix PATH : ${lib.makeBinPath [ nodejs_22 ]}
     ln -s $out/bin/openclaw $out/bin/moltbot
     ln -s $out/bin/openclaw $out/bin/clawdbot
 
