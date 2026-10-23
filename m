From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss-language-server: prune deps before install
Date: Fri, 23 Oct 2026 03:51:12 +0000
Message-ID: <577652.patch.cbef213ba8b1@nixpkgs.nixlore.dev>
In-Reply-To: <577652@nixpkgs.nixlore.dev>
References: <577652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577652/commits/cbef213ba8b1cd98bf28b8f7f7c071df0f5b3ea4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~110mb on installation
---
 pkgs/by-name/ta/tailwindcss-language-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ta/tailwindcss-language-server/package.nix b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
index 81f61b858a42..e8f04b437b46 100644
--- a/pkgs/by-name/ta/tailwindcss-language-server/package.nix
+++ b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
@@ -54,6 +54,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   installPhase = ''
     runHook preInstall
 
