From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wipefreespace: remove with lib
Date: Fri, 29 Aug 2025 04:38:46 +0000
Message-ID: <438122.patch.04c3daae6c12@nixpkgs.nixlore.dev>
In-Reply-To: <438122@nixpkgs.nixlore.dev>
References: <438122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438122/commits/04c3daae6c126f1b44f284b560d2463df9458193
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipefreespace/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wipefreespace/package.nix b/pkgs/by-name/wi/wipefreespace/package.nix
index 3b56b2026837..b913d55a8000 100644
--- a/pkgs/by-name/wi/wipefreespace/package.nix
+++ b/pkgs/by-name/wi/wipefreespace/package.nix
@@ -37,12 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  meta = with lib; {
+  meta = {
     description = "Program which will securely wipe the free space";
     homepage = "https://wipefreespace.sourceforge.io";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ catap ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ catap ];
     mainProgram = "wipefreespace";
   };
 })
