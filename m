From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-tui: use nix-update
Date: Fri, 07 Aug 2026 08:37:21 +0000
Message-ID: <550120.patch.f6e53c1efebb@nixpkgs.nixlore.dev>
In-Reply-To: <550120@nixpkgs.nixlore.dev>
References: <550120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550120/commits/f6e53c1efebb7237603ee5b7f1720f1e25a87bca
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-tui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
index f3128a4c63d7..6076bb742e71 100644
--- a/pkgs/by-name/tw/twitch-tui/package.nix
+++ b/pkgs/by-name/tw/twitch-tui/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
   pkg-config,
   openssl,
 }:
@@ -27,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Twitch chat in the terminal";
     homepage = "https://github.com/Xithrius/twitch-tui";
