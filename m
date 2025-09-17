From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] libxcb: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:27 +0000
Message-ID: <443874.patch.b497602cceb4@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/b497602cceb49e100db320adb76129ad1f7e934b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxcb/package.nix b/pkgs/by-name/li/libxcb/package.nix
index 349ddf5b786e..d1267814119d 100644
--- a/pkgs/by-name/li/libxcb/package.nix
+++ b/pkgs/by-name/li/libxcb/package.nix
@@ -8,7 +8,7 @@
   libxau,
   libxdmcp,
   xcb-proto,
-  windows,
+  windowsPackages,
   writeScript,
   testers,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # $dev/include/xcb/xcb.h includes pthread.h
-  propagatedBuildInputs = lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
+  propagatedBuildInputs = lib.optional stdenv.hostPlatform.isMinGW windowsPackages.pthreads;
 
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
