From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eas-cli: prune deps before install
Date: Sat, 24 Oct 2026 04:09:09 +0000
Message-ID: <578158.patch.00d48eeb1621@nixpkgs.nixlore.dev>
In-Reply-To: <578158@nixpkgs.nixlore.dev>
References: <578158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578158/commits/00d48eeb16213622011df62361a5e5669e1abbb2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~770mb on install
---
 pkgs/by-name/ea/eas-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index 69a2d1e6364d..e208bc5be8c4 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -83,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  # Prune to only production deps to save space
+  preInstall = ''
+    yarn workspaces focus -A --production
+  '';
+
   # yarnInstallHook strips out build outputs within packages/eas-cli resulting in most commands missing from eas-cli.
   installPhase = ''
     runHook preInstall
