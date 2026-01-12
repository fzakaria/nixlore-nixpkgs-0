From: "byteforge38" <joseph.mc0803@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stdenv: simplify replaceStdenv null check
Date: Mon, 12 Jan 2026 04:57:35 +0000
Message-ID: <479234.patch.abfadb9b476e@nixpkgs.nixlore.dev>
In-Reply-To: <479234@nixpkgs.nixlore.dev>
References: <479234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479234/commits/abfadb9b476e914106642cf27a1c88a985dbc4e5
X-GitHub-Login: byteforge38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 53f63245c919..98aefc2bf568 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -43,7 +43,7 @@ in
 # Select the appropriate stages for the platform `system'.
 if crossSystem != localSystem || crossOverlays != [ ] then
   stagesCross
-else if (config.replaceStdenv or null) != null then
+else if config.replaceStdenv != null then
   stagesCustom
 else if localSystem.isLinux then
   stagesLinux
