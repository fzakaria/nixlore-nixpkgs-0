From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] windows.pthreads: Use mingw-w64 pthreads exclusively
Date: Fri, 01 Aug 2025 16:59:07 +0000
Message-ID: <430165.patch.b84321bf4515@nixpkgs.nixlore.dev>
In-Reply-To: <430165@nixpkgs.nixlore.dev>
References: <430165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430165/commits/b84321bf451551c77f62961f847a2cd47efab9bd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pthreads-win32 is old, crusty, and unmaintained.
---
 pkgs/os-specific/windows/default.nix          |  4 +-
 .../windows/pthread-w32/default.nix           | 37 -------------------
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/os-specific/windows/pthread-w32/default.nix

diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 6cbf9a6399a5..5c0261f75991 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -33,13 +33,13 @@ lib.makeScope newScope (
 
     mingw_w64_headers = callPackage ./mingw-w64/headers.nix { };
 
-    mingw_w64_pthreads = callPackage ./mingw-w64/pthreads.nix { stdenv = crossThreadsStdenv; };
+    mingw_w64_pthreads = self.pthreads;
 
     mcfgthreads = callPackage ./mcfgthreads { stdenv = crossThreadsStdenv; };
 
     npiperelay = callPackage ./npiperelay { };
 
-    pthreads = callPackage ./pthread-w32 { };
+    pthreads = callPackage ./mingw-w64/pthreads.nix { stdenv = crossThreadsStdenv; };
 
     libgnurx = callPackage ./libgnurx { };
 
diff --git a/pkgs/os-specific/windows/pthread-w32/default.nix b/pkgs/os-specific/windows/pthread-w32/default.nix
deleted file mode 100644
index 6ddfee437eb7..000000000000
--- a/pkgs/os-specific/windows/pthread-w32/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-}:
-
-stdenv.mkDerivation {
-  pname = "pthreads-w32";
-  version = "2.9.1";
-
-  src = fetchzip {
-    url = "https://sourceware.org/pub/pthreads-win32/pthreads-w32-2-9-1-release.tar.gz";
-    hash = "sha256-PHlICSHvPNoTXEOituTmozEgu/oTyAZVQuIb8I63Eek=";
-  };
-
-  makeFlags = [
-    "CROSS=${stdenv.cc.targetPrefix}"
-    "GC-static"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D libpthreadGC2.a $out/lib/libpthread.a
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "POSIX threads library for Windows";
-    homepage = "https://sourceware.org/pthreads-win32";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.RossSmyth ];
-    platforms = lib.platforms.windows;
-    teams = [ lib.teams.windows ];
-  };
-}
