From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wev: remove with lib
Date: Fri, 29 Aug 2025 09:30:34 +0000
Message-ID: <438192.patch.5692d977fcd3@nixpkgs.nixlore.dev>
In-Reply-To: <438192@nixpkgs.nixlore.dev>
References: <438192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438192/commits/5692d977fcd3ca211c5ad4aae7842ebcf1b97916
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wev/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wev/package.nix b/pkgs/by-name/we/wev/package.nix
index 4bfbace8c38a..7163cabb3a5a 100644
--- a/pkgs/by-name/we/wev/package.nix
+++ b/pkgs/by-name/we/wev/package.nix
@@ -39,16 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://git.sr.ht/~sircmpwn/wev";
     description = "Wayland event viewer";
     longDescription = ''
       This is a tool for debugging events on a Wayland window, analogous to the
       X11 tool xev.
     '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ rewine ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rewine ];
+    platforms = lib.platforms.linux;
     mainProgram = "wev";
   };
 })
