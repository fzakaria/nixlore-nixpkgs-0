From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sable-unwrapped: add removal notice
Date: Mon, 12 Oct 2026 07:29:59 +0000
Message-ID: <573087.patch.e1d1acd88444@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087/commits/e1d1acd88444aa1867daa7bde45df8a4c4e6af62
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sable 1 is no longer maintained upstream, development moved to
Sable 2, which is packaged as sable-next. The notice warns users
by default and links the migration notes.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sa/sable-unwrapped/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sa/sable-unwrapped/package.nix b/pkgs/by-name/sa/sable-unwrapped/package.nix
index 43c054e8cc74..d4dc46a00f61 100644
--- a/pkgs/by-name/sa/sable-unwrapped/package.nix
+++ b/pkgs/by-name/sa/sable-unwrapped/package.nix
@@ -76,5 +76,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       fugi
     ];
+    problems.removal = {
+      message = "Sable 1 is no longer maintained upstream and has been succeeded by Sable 2, packaged as sable-next. Sable 2 migrates Sable 1 sessions on first start, see the migration notes before switching.";
+      urls = [
+        "https://github.com/SableClient/Sable#readme"
+        "https://git.sable.moe/SableClient/sable-next/src/branch/main/docs/v1-v2-migration.md"
+      ];
+    };
   };
 })
