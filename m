From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] {_7zz,_7zip-zstd}/setup-hook.sh: allow safe parent symlinks
Date: Fri, 11 Sep 2026 02:40:55 +0000
Message-ID: <562093.patch.ce18d9ef805e@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/ce18d9ef805ef98ceb23afa6e0d0e4ad09b30e36
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some archives contain relative symlinks with leading `..` components
that nevertheless resolve within the extracted directory. For some
reason, 7z rejects these by default.

Despite its "kSymLinks_AllowDangerous" name in code, bare -snld only
relaxes this enforcement. It still rejects links that escape the root;
bypassing those checks would require -snld20.

Adding -snld to the DMG and .7z unpack hooks allows us to clean up
explicit unpack commands in packages that needed it.
---
 pkgs/by-name/_7/_7zip-zstd/setup-hook.sh | 4 ++--
 pkgs/by-name/_7/_7zz/setup-hook.sh       | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh b/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
index fb1db735eaaa..e1cf7538966b 100644
--- a/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
+++ b/pkgs/by-name/_7/_7zip-zstd/setup-hook.sh
@@ -3,10 +3,10 @@ unpackCmdHooks+=(_tryUnpackDmg)
 
 _try7zip() {
   if ! [[ $curSrc =~ \.7z$ ]]; then return 1; fi
-  7z x "$curSrc"
+  7z x -snld "$curSrc"
 }
 
 _tryUnpackDmg() {
   if ! [[ $curSrc =~ \.dmg$ ]]; then return 1; fi
-  7z x -sns- "$curSrc"
+  7z x -sns- -snld "$curSrc"
 }
diff --git a/pkgs/by-name/_7/_7zz/setup-hook.sh b/pkgs/by-name/_7/_7zz/setup-hook.sh
index 89b81f725660..1ae5bdcef3da 100644
--- a/pkgs/by-name/_7/_7zz/setup-hook.sh
+++ b/pkgs/by-name/_7/_7zz/setup-hook.sh
@@ -1,5 +1,5 @@
 unpackCmdHooks+=(_tryUnpackDmg)
 _tryUnpackDmg() {
     if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
-    7zz x -sns- "$curSrc"
+    7zz x -sns- -snld "$curSrc"
 }
