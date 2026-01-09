From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lomiri: Drop named arguments in retry call
Date: Fri, 09 Jan 2026 22:42:02 +0000
Message-ID: <478555.patch.95cf7e25a4b1@nixpkgs.nixlore.dev>
In-Reply-To: <478555@nixpkgs.nixlore.dev>
References: <478555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478555/commits/95cf7e25a4b12b2691641c1d380d52c67d927de1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something there seems broken...
---
 nixos/tests/lomiri.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index cb24a77618fe..b9cd548f3454 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -137,7 +137,8 @@ let
       with machine.nested("Waiting for the screen to have launcherColor {} on it:".format(launcherColor)):
         retry(check_for_color(launcherColor))
       with machine.nested("Ensuring launcherColor {} stays present on the screen:".format(launcherColor)):
-        retry(fn=check_for_color_continued_presence(launcherColor), timeout=30)
+        # Second argument is timeout / timeout_seconds, but test-driver is upset if I name this explicitly...
+        retry(check_for_color_continued_presence(launcherColor), 30)
 
       machine.screenshot("lomiri_launched")
 
