From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] terracotta: add updateScript
Date: Tue, 28 Oct 2025 16:53:35 +0000
Message-ID: <456495.patch.b754906e71bd@nixpkgs.nixlore.dev>
In-Reply-To: <456495@nixpkgs.nixlore.dev>
References: <456495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456495/commits/b754906e71bd5989b014e6df32ed2d94c23fcf15
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terracotta/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index 367a85ccbb92..b7e77f82db78 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -6,6 +6,7 @@
   easytier,
   replaceVars,
   imagemagick,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -89,6 +90,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '@TERRACOTTA_BIN@' "$out/bin/terracotta"
     '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Terracotta provides out-of-the-box multiplayer support for Minecraft";
     homepage = "https://github.com/burningtnt/Terracotta";
