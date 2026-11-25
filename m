From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webeep-sync: support aarch64-linux
Date: Wed, 25 Nov 2026 12:03:39 +0000
Message-ID: <593020.patch.c0b24ef34242@nixpkgs.nixlore.dev>
In-Reply-To: <593020@nixpkgs.nixlore.dev>
References: <593020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593020/commits/c0b24ef3424224ae05c242360afefd84cc2900d0
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webeep-sync/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
index 911c34414df8..46cebcf775d5 100644
--- a/pkgs/by-name/we/webeep-sync/package.nix
+++ b/pkgs/by-name/we/webeep-sync/package.nix
@@ -90,7 +90,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeWrapper ${electron}/bin/electron $out/bin/${finalAttrs.pname} \
       ${lib.optionalString withDebug ''--set NODE_OPTIONS "--enable-source-maps"''} \
-      --add-flags "$out/lib/node_modules/${finalAttrs.pname}/.webpack/x64/main/index.js" \
+      --add-flags "$out/lib/node_modules/${finalAttrs.pname}/.webpack/${stdenvNoCC.hostPlatform.node.arch}/main/index.js" \
       --add-flags "--user-data-dir=\$HOME/.config/${finalAttrs.pname}"
 
     for size in 32 48 64 72 96 128 256; do
