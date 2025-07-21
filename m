From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: mark badPlatforms on Darwin
Date: Mon, 21 Jul 2025 03:27:09 +0000
Message-ID: <427047.patch.06fc983efb7d@nixpkgs.nixlore.dev>
In-Reply-To: <427047@nixpkgs.nixlore.dev>
References: <427047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427047/commits/06fc983efb7d300b117f1f39148b289ab06512bb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I've never gotten owi to work on Darwin successfully.
Mark it as badPlatforms for now to stop hydra from failing and
nixpkgs-review PRs failures.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ow/owi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 0e52ae8f75d4..0a3ea664efb3 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -85,5 +85,6 @@ ocamlPackages.buildDunePackage rec {
     maintainers = [ lib.maintainers.ethancedwards8 ];
     teams = with lib.teams; [ ngi ];
     mainProgram = "owi";
+    badPlatforms = lib.platforms.darwin;
   };
 }
