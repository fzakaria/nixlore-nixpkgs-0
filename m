From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzip: Do not do extension-based detection let the program do it itself
Date: Thu, 15 Oct 2026 15:00:20 +0000
Message-ID: <574492.patch.672112dd1b7d@nixpkgs.nixlore.dev>
In-Reply-To: <574492@nixpkgs.nixlore.dev>
References: <574492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574492/commits/672112dd1b7d52f00ded56d3eb12b191d66944ae
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lzip/lzip-setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lz/lzip/lzip-setup-hook.sh b/pkgs/by-name/lz/lzip/lzip-setup-hook.sh
index 092ad7737dd1..0349a9d3f587 100644
--- a/pkgs/by-name/lz/lzip/lzip-setup-hook.sh
+++ b/pkgs/by-name/lz/lzip/lzip-setup-hook.sh
@@ -1,5 +1,5 @@
 lzipUnpackCmdHook() {
-    [[ "$1" = *.tar.lz ]] && tar --lzip -xf "$1"
+    tar --lzip -xf "$1"
 }
 
 unpackCmdHooks+=(lzipUnpackCmdHook)
