From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gelly: add nix-update-script
Date: Tue, 07 Jul 2026 12:10:14 +0000
Message-ID: <539248.patch.e86025131c6b@nixpkgs.nixlore.dev>
In-Reply-To: <539248@nixpkgs.nixlore.dev>
References: <539248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539248/commits/e86025131c6bdcde14884199ec10175ebb6c86f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9745447dbe4bf4cad2b2d551e90f4bdb493f1f38)
---
 pkgs/by-name/ge/gelly/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
index ed88f136f97f..aca8cef79442 100644
--- a/pkgs/by-name/ge/gelly/package.nix
+++ b/pkgs/by-name/ge/gelly/package.nix
@@ -14,6 +14,7 @@
   openssl,
   bubblewrap,
   glycin-loaders,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -69,6 +70,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     )
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "A Jellyfin GTK client for Linux focused on music";
     homepage = "https://github.com/Fingel/gelly";
