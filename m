From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] all-packages: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:21 +0000
Message-ID: <443874.patch.eaa02b01c1b6@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/eaa02b01c1b68a6530dc9e7d90d9e81dabc44d7a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b149ee4e56fc..3c68c584e49a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2830,7 +2830,7 @@ with pkgs;
   };
 
   file = callPackage ../tools/misc/file {
-    inherit (windows) libgnurx;
+    inherit (windowsPackages) libgnurx;
   };
 
   findutils = callPackage ../tools/misc/findutils { };
@@ -7582,7 +7582,7 @@ with pkgs;
       inherit (stdenv.hostPlatform) libc;
     in
     if stdenv.hostPlatform.isMinGW then
-      windows.mingw_w64_headers or fallback
+      windowsPackages.mingw_w64_headers or fallback
     else if libc == "nblibc" then
       netbsd.headers
     else
@@ -7618,9 +7618,9 @@ with pkgs;
     else if libc == "musl" then
       musl
     else if libc == "msvcrt" then
-      if stdenv.hostPlatform.isMinGW then windows.mingw_w64 else windows.sdk
+      if stdenv.hostPlatform.isMinGW then windowsPackages.mingw_w64 else windowsPackages.sdk
     else if libc == "ucrt" then
-      if stdenv.hostPlatform.isMinGW then windows.mingw_w64 else windows.sdk
+      if stdenv.hostPlatform.isMinGW then windowsPackages.mingw_w64 else windowsPackages.sdk
     else if libc == "libSystem" then
       if stdenv.hostPlatform.useiOSPrebuilt then darwin.iosSdkPkgs.libraries else darwin.libSystem
     else if libc == "fblibc" then
@@ -7644,7 +7644,7 @@ with pkgs;
         # other possible values: win32 or posix
         model = "mcf";
         # For win32 or posix set this to null
-        package = windows.mcfgthreads;
+        package = windowsPackages.mcfgthreads;
       };
 
   # Only supported on Linux and only on glibc
