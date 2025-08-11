From: "xfnw" <xfnw@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] catgirl: avoid with lib
Date: Mon, 11 Aug 2025 19:20:42 +0000
Message-ID: <432905.patch.a2584f2a4338@nixpkgs.nixlore.dev>
In-Reply-To: <432905@nixpkgs.nixlore.dev>
References: <432905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432905/commits/a2584f2a43381bee3a2e18a09a9cff05f159c1b8
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix
index d0f9a4888bb3..b921bdde8829 100644
--- a/pkgs/by-name/ca/catgirl/package.nix
+++ b/pkgs/by-name/ca/catgirl/package.nix
@@ -39,12 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://git.causal.agency/catgirl/about/";
-    license = licenses.gpl3Plus;
     description = "TLS-only terminal IRC client";
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
     mainProgram = "catgirl";
-    maintainers = with maintainers; [ xfnw ];
+    maintainers = with lib.maintainers; [ xfnw ];
   };
 })
