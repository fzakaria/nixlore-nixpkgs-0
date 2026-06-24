From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-matter-hub: add updateScript
Date: Wed, 24 Jun 2026 07:53:43 +0000
Message-ID: <534843.patch.203f53290a7a@nixpkgs.nixlore.dev>
In-Reply-To: <534843@nixpkgs.nixlore.dev>
References: <534843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534843/commits/203f53290a7ab0f17cd9bcf2bea7477ae1c83698
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-assistant-matter-hub/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
index 937040c43f42..c5e6f7188d8c 100644
--- a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
+++ b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
@@ -7,6 +7,7 @@
   pnpmConfigHook,
   fetchPnpmDeps,
   makeWrapper,
+  nix-update-script,
 }:
 let
   pnpm = pnpm_10;
@@ -92,6 +93,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--use-github-releases" ];
+    };
+  };
+
   meta = {
     description = "Publish your home-assistant instance using Matter";
     homepage = "https://riddix.github.io/home-assistant-matter-hub/";
