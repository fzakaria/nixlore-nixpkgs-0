From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vectorscan: make use of compound licenses
Date: Fri, 12 Jun 2026 21:50:12 +0000
Message-ID: <531167.patch.b72aa0e2903c@nixpkgs.nixlore.dev>
In-Reply-To: <531167@nixpkgs.nixlore.dev>
References: <531167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531167/commits/b72aa0e2903cc97624cb8c66d43d5bd99729cc4a
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorscan/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 2f7a23143f85..72262bd49747 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -116,11 +116,13 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.vectorcamp.gr/vectorscan/";
     changelog = "https://github.com/VectorCamp/vectorscan/blob/${finalAttrs.src.rev}/CHANGELOG-vectorscan.md";
     platforms = lib.platforms.unix;
-    license = with lib.licenses; [
-      bsd3 # and
-      bsd2 # and
-      lib.licenses.boost
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        bsd3
+        bsd2
+        lib.licenses.boost
+      ];
     maintainers = with lib.maintainers; [
       tnias
       vlaci
