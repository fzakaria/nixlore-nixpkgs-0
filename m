From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnfs: 5.0.2 -> 5.0.3
Date: Sun, 07 Jun 2026 21:12:41 +0000
Message-ID: <529258.patch.60188695d3fb@nixpkgs.nixlore.dev>
In-Reply-To: <529258@nixpkgs.nixlore.dev>
References: <529258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529258/commits/60188695d3fba9cf329ceb0bd7782d7ed3876d4b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sahlberg/libnfs/compare/libnfs-5.0.2...libnfs-5.0.3
---
 pkgs/by-name/li/libnfs/package.nix | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/li/libnfs/package.nix b/pkgs/by-name/li/libnfs/package.nix
index 305b95a852f1..ef8e36e810a9 100644
--- a/pkgs/by-name/li/libnfs/package.nix
+++ b/pkgs/by-name/li/libnfs/package.nix
@@ -2,36 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnfs";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchFromGitHub {
     owner = "sahlberg";
     repo = "libnfs";
-    rev = "libnfs-${finalAttrs.version}";
-    sha256 = "sha256-rdxi5bPXHTICZQIj/CmHgZ/V70svnITJj/OSF4mmC3o=";
+    tag = "libnfs-${finalAttrs.version}";
+    hash = "sha256-OFzoDCDBo+O7PtUKcyKnUJJ9TrALrkvk5Yo0zn08Q6w=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  patches = [
-    # Fixes 100% CPU usage in multi-threaded mode
-    (fetchpatch {
-      url = "https://github.com/sahlberg/libnfs/commit/34d6fe37e986da5b0ced86cd028a88e482537d5a.patch";
-      sha256 = "sha256-i7mi+TVdkLb4MztT5Ic/Q8XBIWk9lo8v5bNjHOr6LaI=";
-    })
-    # Fixes deprecation warnings on macOS
-    (fetchpatch {
-      url = "https://github.com/sahlberg/libnfs/commit/f6631c54a7b0385988f11357bf96728a6d7345b9.patch";
-      sha256 = "sha256-xLRZ9J1vr04n//gNv9ljUBt5LHUGBRRVIXJCMlFbHFI=";
-    })
-  ];
-
   configureFlags = [
     "--enable-pthread"
   ];
