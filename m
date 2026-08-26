From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zotero: make reproducible by setting BUILD_ID
Date: Wed, 26 Aug 2026 15:11:54 +0000
Message-ID: <556757.patch.44a9556dfb00@nixpkgs.nixlore.dev>
In-Reply-To: <556757@nixpkgs.nixlore.dev>
References: <556757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556757/commits/44a9556dfb0024ee65a68ccb6ed66492426e2650
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/build-fixes.patch | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/zo/zotero/build-fixes.patch b/pkgs/by-name/zo/zotero/build-fixes.patch
index a73720f012a6..c780f271d02a 100644
--- a/pkgs/by-name/zo/zotero/build-fixes.patch
+++ b/pkgs/by-name/zo/zotero/build-fixes.patch
@@ -2,6 +2,16 @@ diff --git a/app/build.sh b/app/build.sh
 index de092bde16..2e58b687e7 100755
 --- a/app/build.sh
 +++ b/app/build.sh
+@@ -241,7 +241,8 @@ if [ "$UPDATE_CHANNEL" == "beta" ] || [ "$UPDATE_CHANNEL" == "dev" ] || [ "$UPDA
+ 	DEVTOOLS=1
+ fi
+ if [ -z "$UPDATE_CHANNEL" ]; then UPDATE_CHANNEL="default"; fi
+-BUILD_ID=`date +%Y%m%d%H%M%S`
++# Keep the build reproducible by deriving the build ID from SOURCE_DATE_EPOCH
++BUILD_ID=${SOURCE_DATE_EPOCH:-0}
+ 
+ # Paths to Gecko runtimes
+ MAC_RUNTIME_PATH="$CALLDIR/xulrunner/Firefox.app"
 @@ -644,11 +644,6 @@ if [ $BUILD_MAC == 1 ]; then
  		cp "$MAC_RUNTIME_PATH/../MacOS/XUL" "$CONTENTSDIR/MacOS/"
  	fi
