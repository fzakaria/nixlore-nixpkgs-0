From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maloader: fix license
Date: Tue, 06 Oct 2026 21:22:49 +0000
Message-ID: <571059.patch.31077578413f@nixpkgs.nixlore.dev>
In-Reply-To: <571059@nixpkgs.nixlore.dev>
References: <571059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571059/commits/31077578413f59d459c7831e7984bfb4495a2e20
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ma/maloader/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maloader/package.nix b/pkgs/by-name/ma/maloader/package.nix
index bb0f744f37b6..e97077247792 100644
--- a/pkgs/by-name/ma/maloader/package.nix
+++ b/pkgs/by-name/ma/maloader/package.nix
@@ -56,7 +56,15 @@ stdenv.mkDerivation {
   meta = {
     description = "Mach-O loader for Linux";
     homepage = "https://github.com/shinh/maloader";
-    license = lib.licenses.bsd2;
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          bsd2
+          gpl3Only
+        ])
+        apple-psl10
+      ];
     maintainers = with lib.maintainers; [ wegank ];
     inherit (opencflite.meta) platforms;
   };
