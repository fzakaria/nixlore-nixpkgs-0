From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] ocsp-server: fix updateScript to skip test tags
Date: Wed, 18 Nov 2026 20:06:49 +0000
Message-ID: <590055.patch.85876b2135f8@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/85876b2135f8d20dbbc0c9c0957063d0649bcfb0
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has a v0.8.0-test tag newer than the v0.7.x releases, and nix-update only treats alpha, beta, rc and similar words as pre-releases, so the bot tried to update to 0.8.0-test, which does not build. Only take plain vX.Y.Z tags. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/oc/ocsp-server/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/ocsp-server/package.nix b/pkgs/by-name/oc/ocsp-server/package.nix
index 5d648be6b44f..35467dbc4cc8 100644
--- a/pkgs/by-name/oc/ocsp-server/package.nix
+++ b/pkgs/by-name/oc/ocsp-server/package.nix
@@ -54,7 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$" ];
+    };
   };
 
   meta = {
