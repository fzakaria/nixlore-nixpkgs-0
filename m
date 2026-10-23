From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openspec: Prune deps before installation
Date: Fri, 23 Oct 2026 03:07:12 +0000
Message-ID: <577638.patch.a3070cd79b02@nixpkgs.nixlore.dev>
In-Reply-To: <577638@nixpkgs.nixlore.dev>
References: <577638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577638/commits/a3070cd79b0230a724d2a6e2714246f502ba4cb3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~65mb of install size
---
 pkgs/by-name/op/openspec/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
index 71898d750ccb..6487ba82de58 100644
--- a/pkgs/by-name/op/openspec/package.nix
+++ b/pkgs/by-name/op/openspec/package.nix
@@ -47,6 +47,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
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
 
