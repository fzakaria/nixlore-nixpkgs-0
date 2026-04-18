From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] darwin.dyld: fix build with updated source release headers
Date: Sat, 18 Apr 2026 19:01:48 +0000
Message-ID: <511211.patch.4303a89e8ee8@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/4303a89e8ee89fe7d1c8137f90fe8164b489b462
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/dy/dyld/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
index 5e6217ddef7d..2b36d104d7a2 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
@@ -30,6 +30,9 @@ let
     name = "dyld-deps-private-headers";
 
     buildCommand = ''
+      install -D -t "$out/include" \
+        '${Libc}/include/_bounds.h'
+
       mkdir -p "$out/include/System"
       for dir in arm i386 machine; do
         mkdir -p "$out/include/$dir"
@@ -45,9 +48,8 @@ let
         '${Libc}/stdlib/FreeBSD/atexit.h'
 
       install -D -m644 -t "$out/include/System/sys" \
-        '${xnu}/bsd/sys/csr.h'
-      substitute '${xnu}/bsd/sys/fsgetpath.h' "$out/include/System/sys/fsgetpath.h" \
-        --replace-fail '#ifdef __APPLE_API_PRIVATE' '#if 1'
+        '${xnu}/bsd/sys/csr.h' \
+        '${xnu}/bsd/sys/fsgetpath.h'
 
       install -D -m644 -t "$out/include" \
         '${libplatform}/private/_simple.h' \
