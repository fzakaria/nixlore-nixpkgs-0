From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dropbox: drop support for i686
Date: Mon, 23 Mar 2026 22:52:13 +0000
Message-ID: <502849.patch.701296d25b20@nixpkgs.nixlore.dev>
In-Reply-To: <502849@nixpkgs.nixlore.dev>
References: <502849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502849/commits/701296d25b20d8832d7691c34c7c1374848a727b
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/dropbox/default.nix            | 23 +++----------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index ae424918dad6..2ad66b9cf842 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildFHSEnv,
   writeScript,
@@ -9,21 +8,8 @@
 # Dropbox client to bootstrap installation.
 # The client is self-updating, so the actual version may be newer.
 let
-  version =
-    {
-      x86_64-linux = "217.4.4417";
-      i686-linux = "206.3.6386";
-    }
-    .${stdenv.hostPlatform.system} or "";
-
-  arch =
-    {
-      x86_64-linux = "x86_64";
-      i686-linux = "x86";
-    }
-    .${stdenv.hostPlatform.system};
-
-  installer = "https://clientupdates.dropboxstatic.com/dbx-releng/client/dropbox-lnx.${arch}-${version}.tar.gz";
+  version = "217.4.4417";
+  installer = "https://clientupdates.dropboxstatic.com/dbx-releng/client/dropbox-lnx.x86_64-${version}.tar.gz";
 
   desktopItem = makeDesktopItem {
     name = "dropbox";
@@ -129,10 +115,7 @@ buildFHSEnv {
     homepage = "https://www.dropbox.com/";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ ttuegel ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
+    platforms = [ "x86_64-linux" ];
     mainProgram = "dropbox";
   };
 }
