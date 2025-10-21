From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pounce: avoid with lib
Date: Tue, 21 Oct 2025 22:26:29 +0000
Message-ID: <454372.patch.ffbd32696827@nixpkgs.nixlore.dev>
In-Reply-To: <454372@nixpkgs.nixlore.dev>
References: <454372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454372/commits/ffbd32696827d7a1ef3ff371424c4b181a1e4cec
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pounce/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index e7ca38499fd2..426c77dfb57f 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -29,11 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=$(out)"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://code.causal.agency/june/pounce";
     description = "Simple multi-client TLS-only IRC bouncer";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ edef ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ edef ];
   };
 })
