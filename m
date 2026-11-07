From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terracotta: fix build with system libs
Date: Sat, 07 Nov 2026 06:07:01 +0000
Message-ID: <584298.patch.900b6e4ba1a8@nixpkgs.nixlore.dev>
In-Reply-To: <584298@nixpkgs.nixlore.dev>
References: <584298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584298/commits/900b6e4ba1a803ff51dfba06033398f785c02be2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/te/terracotta/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index ffff761c9723..5742cd787dbc 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -5,8 +5,10 @@
   fetchFromGitHub,
   callPackage,
   easytier,
+  pkg-config,
   replaceVars,
   imagemagick,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -51,7 +53,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/Library/LaunchAgents/net.burningtnt.terracotta.daemon.plist' "$daemon_plist"
   '';
 
-  nativeBuildInputs = [ imagemagick ];
+  nativeBuildInputs = [
+    imagemagick
+    pkg-config
+  ];
+
+  buildInputs = [ zstd ];
 
   cargoBuildFlags = [
     "--bin"
