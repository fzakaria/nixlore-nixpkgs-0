From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svgo: prune deps before install
Date: Fri, 23 Oct 2026 03:46:35 +0000
Message-ID: <577651.patch.b7ada326dd35@nixpkgs.nixlore.dev>
In-Reply-To: <577651@nixpkgs.nixlore.dev>
References: <577651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577651/commits/b7ada326dd352cbde01d0ffc0a27f5e19e8b50fc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~130mb on install
---
 pkgs/by-name/sv/svgo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sv/svgo/package.nix b/pkgs/by-name/sv/svgo/package.nix
index fa93156b25c5..ae001b144066 100644
--- a/pkgs/by-name/sv/svgo/package.nix
+++ b/pkgs/by-name/sv/svgo/package.nix
@@ -39,6 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   installPhase = ''
     runHook preInstall
 
