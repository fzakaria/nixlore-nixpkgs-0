From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/console: ensure colors list is empty or contains 16 elements
Date: Fri, 09 Jan 2026 14:36:07 +0000
Message-ID: <478427.patch.9ac5c6034355@nixpkgs.nixlore.dev>
In-Reply-To: <478427@nixpkgs.nixlore.dev>
References: <478427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478427/commits/9ac5c603435520a2a7097e7d84f45675a62694e0
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure the console.colors list is empty or contains exactly 16 elements
to catch run time bugs at build time.
---
 nixos/modules/config/console.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 8db6c31091cb..cae033e9a6e4 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -77,7 +77,9 @@ in
     };
 
     colors = lib.mkOption {
-      type = with lib.types; listOf (strMatching "[[:xdigit:]]{6}");
+      type =
+        with lib.types;
+        addCheck (listOf (strMatching "[[:xdigit:]]{6}")) (list: list == [ ] || builtins.length list == 16);
       default = [ ];
       example = [
         "002b36"
