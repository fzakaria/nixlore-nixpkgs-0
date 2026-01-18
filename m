From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dbmate: add updateScript
Date: Sun, 18 Jan 2026 23:19:45 +0000
Message-ID: <481462.patch.eafb9bb21923@nixpkgs.nixlore.dev>
In-Reply-To: <481462@nixpkgs.nixlore.dev>
References: <481462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481462/commits/eafb9bb21923b8d5298ff1b2eb0b267f72dd654d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbmate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/db/dbmate/package.nix b/pkgs/by-name/db/dbmate/package.nix
index 019ede707d96..df685707607f 100644
--- a/pkgs/by-name/db/dbmate/package.nix
+++ b/pkgs/by-name/db/dbmate/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 
   # testing
   sqlite,
@@ -26,6 +27,8 @@ buildGoModule (finalAttrs: {
     sqlite
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Database migration tool";
     mainProgram = "dbmate";
