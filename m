From: "jappeace-sloth" <sloth@jappie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.ndk-bundle: use jdk_headless instead of jdk
Date: Wed, 08 Apr 2026 14:03:09 +0000
Message-ID: <507955.patch.b050c15a4a2b@nixpkgs.nixlore.dev>
In-Reply-To: <507955@nixpkgs.nixlore.dev>
References: <507955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507955/commits/b050c15a4a2b815bdd1aa7dee3c37a2a2e0ea9b9
X-GitHub-Login: jappeace-sloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ndk-build only needs java/javac, not GUI capabilities.
Switching to jdk_headless drops ~257 MB of unnecessary
desktop dependencies (GTK+3, icu4c, harfbuzz, cups, systemd)
from the closure.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/development/mobile/androidenv/ndk-bundle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index e9cd377af2d8..a9ea5548a199 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -24,7 +24,7 @@ let
         gawk
         gnugrep
         gnused
-        jdk
+        jdk_headless
         python3
         which
       ]
