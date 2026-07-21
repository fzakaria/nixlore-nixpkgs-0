From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netproc: 0.6.6 -> 0.6.7
Date: Tue, 21 Jul 2026 14:12:43 +0000
Message-ID: <544236.patch.9ffa91d8440f@nixpkgs.nixlore.dev>
In-Reply-To: <544236@nixpkgs.nixlore.dev>
References: <544236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544236/commits/9ffa91d8440fa537f82d37ce5111ef9dff589768
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add passthru.updateScript
---
 pkgs/by-name/ne/netproc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netproc/package.nix b/pkgs/by-name/ne/netproc/package.nix
index 598d9992458c..8a87123b641d 100644
--- a/pkgs/by-name/ne/netproc/package.nix
+++ b/pkgs/by-name/ne/netproc/package.nix
@@ -3,23 +3,26 @@
   stdenv,
   fetchFromGitHub,
   ncurses,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netproc";
-  version = "0.6.6";
+  version = "0.6.7";
 
   src = fetchFromGitHub {
     owner = "berghetti";
     repo = "netproc";
     rev = finalAttrs.version;
-    hash = "sha256-OQWlFwCga33rTseLeO8rAd+pkLHbSNf3YI5OSwrdIyk=";
+    hash = "sha256-EqCyh0WNz7B2B1SFgFQT2MFk8+OVPsy5n3EFt64HJ+E=";
   };
 
   buildInputs = [ ncurses ];
 
   installFlags = [ "prefix=$(out)" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool to monitor network traffic based on processes";
     homepage = "https://github.com/berghetti/netproc";
