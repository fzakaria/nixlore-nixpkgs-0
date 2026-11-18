From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodplug: 0.8.9.0 -> 0.8.9.2
Date: Wed, 18 Nov 2026 21:57:22 +0000
Message-ID: <590095.patch.f77267fdd9e5@nixpkgs.nixlore.dev>
In-Reply-To: <590095@nixpkgs.nixlore.dev>
References: <590095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590095/commits/f77267fdd9e532898c1ca4751502496f7337379a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmodplug/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libmodplug/package.nix b/pkgs/by-name/li/libmodplug/package.nix
index 5c7a2279dc99..f3c0423fa970 100644
--- a/pkgs/by-name/li/libmodplug/package.nix
+++ b/pkgs/by-name/li/libmodplug/package.nix
@@ -7,19 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmodplug";
-  version = "0.8.9.0";
+  version = "0.8.9.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/modplug-xmms/libmodplug/${finalAttrs.version}/libmodplug-${finalAttrs.version}.tar.gz";
-    sha256 = "1pnri98a603xk47smnxr551svbmgbzcw018mq1k6srbrq6kaaz25";
+    hash = "sha256-5NnLRtp4pjnW6ttP86uVX2jDCZV5tTEK9ks3CR4olX4=";
   };
 
   postPatch = ''
-    # Unfortunately, upstream appears inactive and the patches from the fork don’t apply cleanly.
-    # Modify `src/fastmix.cpp` to remove usage of the register storage class, which is
-    # not allowed in C++17 and is an error in clang 16.
-    substituteInPlace src/fastmix.cpp --replace-fail 'register ' ""
-
     substituteInPlace libmodplug.pc.in \
       --replace-fail 'includedir=''${prefix}/include' 'includedir=@includedir@'
   '';
