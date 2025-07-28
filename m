From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] waydroid-helper: apply nixfmt
Date: Mon, 28 Jul 2025 17:30:10 +0000
Message-ID: <429140.patch.958201f3bf65@nixpkgs.nixlore.dev>
In-Reply-To: <429140@nixpkgs.nixlore.dev>
References: <429140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429140/commits/958201f3bf65a10c5257e8cac62f64b28fda1927
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 7998d6a6560d..38c79c1b5af2 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -84,11 +84,13 @@ python3Packages.buildPythonApplication rec {
 
   makeWrapperArgs = [
     "\${gappsWrapperArgs[@]}"
-    "--prefix PATH : ${lib.makeBinPath [
-      e2fsprogs
-      fakeroot
-      unzip
-    ]}"
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        e2fsprogs
+        fakeroot
+        unzip
+      ]
+    }"
   ];
 
   postInstallCheck = ''
