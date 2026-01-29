From: "poyo86" <232233992+poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: fix crash at startup with steam
Date: Thu, 29 Jan 2026 16:52:39 +0000
Message-ID: <485087.patch.7f2e01bea4d9@nixpkgs.nixlore.dev>
In-Reply-To: <485087@nixpkgs.nixlore.dev>
References: <485087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485087/commits/7f2e01bea4d9a7b711ecc616b428519ce3f6413e
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cage/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
index 0d7e15158985..6fe700fa152e 100644
--- a/pkgs/by-name/ca/cage/package.nix
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -34,11 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # backport of https://github.com/cage-kiosk/cage/pull/461
+    # and https://github.com/cage-kiosk/cage/pull/464
     # to fix https://github.com/cage-kiosk/cage/issues/456
+    # and https://github.com/cage-kiosk/cage/pull/463
     # remove on next release
     (fetchpatch {
-      url = "https://github.com/cage-kiosk/cage/commit/832e88b0c964a324bb09c7af02ed0650b73dfb9b.patch";
-      hash = "sha256-8dyJL46xXGkw3pF9uskX8H72s0hUO1BhU2UMaoEwz4U=";
+      url = "https://github.com/cage-kiosk/cage/compare/f9626f79519f8ee22d7bb0c3880a66791d82f923..73bf1c8bd6bbeabe2c05cee8a8a55edbd45e7982.patch";
+      hash = "sha256-zCrmv90CWbsPuBTxjLT+m0WmmkWiJj7b786Krbm4mEs=";
     })
   ];
 
