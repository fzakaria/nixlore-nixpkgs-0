From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] moodle: 5.0.4 -> 5.0.6
Date: Thu, 26 Mar 2026 13:37:59 +0000
Message-ID: <503745.patch.94366e9ebc05@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/94366e9ebc051f997c2c9b27c9d994f659e116c4
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-26045 / https://github.com/NixOS/nixpkgs/issues/494335
* CVE-2026-26046 / https://github.com/NixOS/nixpkgs/issues/494334
* CVE-2026-26047 / https://github.com/NixOS/nixpkgs/issues/494337

Changes:
https://moodledev.io/general/releases/5.0/5.0.5
https://moodledev.io/general/releases/5.0/5.0.6

Not-cherry-picked-because: unstable is using the 5.1.x branch
---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index f49036c24914..fb0d425c92b4 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "5.0.4";
+  version = "5.0.6";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-AhW1AF6IFK3BDRQqTkJom08IwEABZdeh8r+ro4P0Res=";
+    hash = "sha256-T8ueeYqPwqf6DkyXfeAA+NkLArkR1OHZqkRe32SOf3o=";
   };
 
   phpConfig = writeText "config.php" ''
