From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tennix: add updateScript
Date: Wed, 10 Sep 2025 13:05:05 +0000
Message-ID: <441765.patch.7ecfdc75ce02@nixpkgs.nixlore.dev>
In-Reply-To: <441765@nixpkgs.nixlore.dev>
References: <441765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441765/commits/7ecfdc75ce0282ce0ba3cfb473d49d8dab39b3b4
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tennix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/tennix/package.nix b/pkgs/by-name/te/tennix/package.nix
index 11bdb0bc78c0..ba66588faee3 100644
--- a/pkgs/by-name/te/tennix/package.nix
+++ b/pkgs/by-name/te/tennix/package.nix
@@ -9,6 +9,7 @@
   SDL_ttf,
   SDL_net,
   python3,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,6 +41,8 @@ stdenv.mkDerivation rec {
     runHook postConfigure
   '';
 
+  passthru.updateScript = gitUpdater { rev-prefix = "tennix-"; };
+
   meta = with lib; {
     homepage = "https://icculus.org/tennix/";
     description = "Classic Championship Tour 2011";
