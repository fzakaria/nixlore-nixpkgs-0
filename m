From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyrpg-player: fix meta.mainProgram
Date: Fri, 30 Jan 2026 13:20:56 +0000
Message-ID: <485322.patch.8df5e0fabfaa@nixpkgs.nixlore.dev>
In-Reply-To: <485322@nixpkgs.nixlore.dev>
References: <485322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485322/commits/8df5e0fabfaa2b4c449fe4f011a9ed9988fb5f70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8251717ec76419c435f33732fa5b7e8e33dc995d)
---
 pkgs/by-name/ea/easyrpg-player/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index 7174c5be81c5..7938b789d073 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -126,6 +126,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.all;
-    mainProgram = lib.optionalString stdenv.hostPlatform.isDarwin "EasyRPG Player";
+    mainProgram = if stdenv.hostPlatform.isDarwin then "EasyRPG Player" else "easyrpg-player";
   };
 }
