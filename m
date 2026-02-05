From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] mpvScripts: remove meta = with lib;
Date: Thu, 05 Feb 2026 20:42:15 +0000
Message-ID: <487414.patch.ef2ed476e114@nixpkgs.nixlore.dev>
In-Reply-To: <487414@nixpkgs.nixlore.dev>
References: <487414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487414/commits/ef2ed476e1146e4f7e91b4072090a10fb4ecd706
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mp/mpv/scripts/cut.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/cut.nix b/pkgs/by-name/mp/mpv/scripts/cut.nix
index 592afadcb1e5..d5d59b14bea6 100644
--- a/pkgs/by-name/mp/mpv/scripts/cut.nix
+++ b/pkgs/by-name/mp/mpv/scripts/cut.nix
@@ -29,10 +29,10 @@ stdenvNoCC.mkDerivation {
 
   passthru.scriptName = "cut.lua";
 
-  meta = with lib; {
+  meta = {
     description = "An mpv plugin for cutting videos incredibly quickly";
     homepage = "https://github.com/familyfriendlymikey/mpv-cut";
-    license = licenses.unfree; # the repository doesn't have a license
-    maintainers = with maintainers; [ ncfavier ];
+    license = lib.licenses.unfree; # the repository doesn't have a license
+    maintainers = with lib.maintainers; [ ncfavier ];
   };
 }
