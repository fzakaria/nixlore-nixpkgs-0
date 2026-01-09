From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lomiri: Adjust `retry()` timeout parameter
Date: Fri, 09 Jan 2026 23:48:51 +0000
Message-ID: <478571.patch.106bc9379a91@nixpkgs.nixlore.dev>
In-Reply-To: <478571@nixpkgs.nixlore.dev>
References: <478571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478571/commits/106bc9379a91594e4fe5e2f4d1e96a7db69f13ad
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index cb24a77618fe..c7cc33d94a94 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -137,7 +137,7 @@ let
       with machine.nested("Waiting for the screen to have launcherColor {} on it:".format(launcherColor)):
         retry(check_for_color(launcherColor))
       with machine.nested("Ensuring launcherColor {} stays present on the screen:".format(launcherColor)):
-        retry(fn=check_for_color_continued_presence(launcherColor), timeout=30)
+        retry(fn=check_for_color_continued_presence(launcherColor), timeout_seconds=30)
 
       machine.screenshot("lomiri_launched")
 
