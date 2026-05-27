From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppp: 2.5.2 -> 2.5.3
Date: Wed, 27 May 2026 20:40:27 +0000
Message-ID: <525003.patch.3367ebbe74be@nixpkgs.nixlore.dev>
In-Reply-To: <525003@nixpkgs.nixlore.dev>
References: <525003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525003/commits/3367ebbe74becf509a93d432c41a03b57547725c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/ppp-project/ppp/releases/tag/v2.5.3
---
 pkgs/by-name/pp/ppp/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index 547c7ee8f7dd..e392ee4f78ac 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -2,7 +2,6 @@
   autoreconfHook,
   bash,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   libpcap,
   libxcrypt,
@@ -16,25 +15,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.5.2";
+  version = "2.5.3";
   pname = "ppp";
 
   src = fetchFromGitHub {
     owner = "ppp-project";
     repo = "ppp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NV8U0F8IhHXn0YuVbfFr992ATQZaXA16bb5hBIwm9Gs=";
+    hash = "sha256-dl0mjiCFpeJwJC7UmJc0vx6K0FOrN4ORTIXEKG5Ykrg=";
   };
 
-  patches = [
-    # Fix build with gcc15
-    # https://github.com/ppp-project/ppp/pull/548
-    (fetchpatch {
-      url = "https://github.com/ppp-project/ppp/commit/05361692ee7d6260ce5c04c9fa0e5a1aa7565323.patch";
-      hash = "sha256-ybuWyA1t9IJ1Sg06a0b0tin4qssr0qzmenfGoA1X0BE=";
-    })
-  ];
-
   configureFlags = [
     "--localstatedir=/var"
     "--sysconfdir=/etc"
