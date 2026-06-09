From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yadmMinimal: allow overriding`yadm`'s arguments
Date: Tue, 09 Jun 2026 14:42:27 +0000
Message-ID: <529970.patch.229646581c0a@nixpkgs.nixlore.dev>
In-Reply-To: <529970@nixpkgs.nixlore.dev>
References: <529970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529970/commits/229646581c0a9c7bdb247dee469689bd2ddd1900
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadmMinimal/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ya/yadmMinimal/package.nix b/pkgs/by-name/ya/yadmMinimal/package.nix
index 7554c12469d1..6b1776d00f83 100644
--- a/pkgs/by-name/ya/yadmMinimal/package.nix
+++ b/pkgs/by-name/ya/yadmMinimal/package.nix
@@ -1,10 +1,14 @@
 {
   yadm,
-}:
-yadm.override {
-  withAwk = false;
-  withEsh = false;
-  withJ2 = false;
-  withGpg = false;
-  withOpenssl = false;
-}
+  ...
+}@args:
+yadm.override (
+  {
+    withAwk = false;
+    withEsh = false;
+    withJ2 = false;
+    withGpg = false;
+    withOpenssl = false;
+  }
+  // removeAttrs args [ "yadm" ]
+)
