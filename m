From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jfsutils: use more generic output variables
Date: Fri, 23 Jan 2026 10:37:45 +0000
Message-ID: <483024.patch.a2391407b716@nixpkgs.nixlore.dev>
In-Reply-To: <483024@nixpkgs.nixlore.dev>
References: <483024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483024/commits/a2391407b7163be8f83534f6f051228d962c0f63
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfsutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jfsutils/package.nix b/pkgs/by-name/jf/jfsutils/package.nix
index 71e4c611ffc2..eb99ea73ebb7 100644
--- a/pkgs/by-name/jf/jfsutils/package.nix
+++ b/pkgs/by-name/jf/jfsutils/package.nix
@@ -46,8 +46,8 @@ stdenv.mkDerivation rec {
 
   # this required for wipefreespace
   postInstall = ''
-    install -Dm644 include/*.h -t $out/include
-    install -Dm644 ./libfs/libfs.a -t $out/lib
+    install -Dm644 include/*.h -t ''${!outputDev}/include
+    install -Dm644 ./libfs/libfs.a -t ''${!outputLib}/lib
   '';
 
   meta = {
