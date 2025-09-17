From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] python: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:17 +0000
Message-ID: <443874.patch.ccf341e16807@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/ccf341e168076de8eaea27aec657037c4c473248
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 0b2a3e1a59d8..4d431666d573 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -35,7 +35,7 @@
 
   # platform-specific dependencies
   bashNonInteractive,
-  windows,
+  windowsPackages,
 
   # optional dependencies
   bluezSupport ? !withMinimalDeps && stdenv.hostPlatform.isLinux,
@@ -257,8 +257,8 @@ let
       bluez-headers
     ]
     ++ optionals stdenv.hostPlatform.isMinGW [
-      windows.dlfcn
-      windows.pthreads
+      windowsPackages.dlfcn
+      windowsPackages.pthreads
     ]
     ++ optionals tzdataSupport [
       tzdata
