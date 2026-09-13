From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/39] localsend: make extraWrapProgramArgs a list
Date: Sun, 13 Sep 2026 16:10:39 +0000
Message-ID: <562933.patch.199d89253ae4@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/199d89253ae4ebce19e257f5f09737fc17e93519
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/linux.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index bcd14e8756f3..5af1a024f2ed 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -88,9 +88,12 @@ flutter341.buildFlutterApplication (finalAttrs: {
     done
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/localsend/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/localsend/lib"
+  ];
 
   desktopItems = [
     (makeDesktopItem {
