From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yices: remove with lib
Date: Sun, 24 Aug 2025 08:40:46 +0000
Message-ID: <436408.patch.7a241300bc55@nixpkgs.nixlore.dev>
In-Reply-To: <436408@nixpkgs.nixlore.dev>
References: <436408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436408/commits/7a241300bc5522916ffcbca18e25c2dd029d946c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yi/yices/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/yi/yices/package.nix b/pkgs/by-name/yi/yices/package.nix
index 729d88f294d3..0104fea519ed 100644
--- a/pkgs/by-name/yi/yices/package.nix
+++ b/pkgs/by-name/yi/yices/package.nix
@@ -51,11 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ ncurses5 ];
 
-  meta = with lib; {
+  meta = {
     description = "High-performance theorem prover and SMT solver";
     homepage = "https://yices.csl.sri.com";
-    license = licenses.gpl3;
-    platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ thoughtpolice ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ thoughtpolice ];
   };
 })
