From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jfsutils: use install command instead of mkdir & cp
Date: Fri, 23 Jan 2026 10:37:44 +0000
Message-ID: <483024.patch.3fc100857b58@nixpkgs.nixlore.dev>
In-Reply-To: <483024@nixpkgs.nixlore.dev>
References: <483024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483024/commits/3fc100857b58599345b42112de72bf6240a0606a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfsutils/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jf/jfsutils/package.nix b/pkgs/by-name/jf/jfsutils/package.nix
index a0cfb595d06e..71e4c611ffc2 100644
--- a/pkgs/by-name/jf/jfsutils/package.nix
+++ b/pkgs/by-name/jf/jfsutils/package.nix
@@ -46,10 +46,8 @@ stdenv.mkDerivation rec {
 
   # this required for wipefreespace
   postInstall = ''
-    mkdir -p $out/include
-    cp include/*.h $out/include
-    mkdir -p $out/lib
-    cp ./libfs/libfs.a $out/lib
+    install -Dm644 include/*.h -t $out/include
+    install -Dm644 ./libfs/libfs.a -t $out/lib
   '';
 
   meta = {
