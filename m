From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] cygwin.newlib-cygwin-nobin: remove
Date: Tue, 30 Sep 2025 16:24:30 +0000
Message-ID: <447520.patch.96e83b0389db@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/96e83b0389dbeb8f82f0e67811158f4c99250569
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/default.nix | 2 --
 pkgs/top-level/all-packages.nix     | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
index 09f69ff9f9b2..0bbf4d96c519 100644
--- a/pkgs/os-specific/cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
       w32api-headers = callPackage ./w32api { headersOnly = true; };
 
       newlib-cygwin = callPackage ./newlib-cygwin { };
-      # this is here to avoid symlinks being made to cygwin1.dll in /nix/store
-      newlib-cygwin-nobin = callPackage ./newlib-cygwin/nobin.nix { };
       newlib-cygwin-headers = callPackage ./newlib-cygwin { headersOnly = true; };
     };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c42b9fc4003..8a26101591ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6849,7 +6849,7 @@ with pkgs;
     else if libc == "ucrt" then
       if stdenv.hostPlatform.isMinGW then windows.mingw_w64 else windows.sdk
     else if libc == "cygwin" then
-      cygwin.newlib-cygwin-nobin
+      cygwin.newlib-cygwin
     else if libc == "libSystem" then
       if stdenv.hostPlatform.useiOSPrebuilt then darwin.iosSdkPkgs.libraries else darwin.libSystem
     else if libc == "fblibc" then
