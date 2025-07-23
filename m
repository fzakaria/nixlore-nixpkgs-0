From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenith-nvidia: move assert to meta.platforms check
Date: Wed, 23 Jul 2025 07:18:03 +0000
Message-ID: <427665.patch.56bdc5f3f639@nixpkgs.nixlore.dev>
In-Reply-To: <427665@nixpkgs.nixlore.dev>
References: <427665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427665/commits/56bdc5f3f639604fe72d584c90ac3f04d2da69b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using asserts for these kinds of checks breaks CI and requires ugly
workarounds to catch them. Errors reported via `meta.platforms` can be
caught and ignored nicely.

(cherry picked from commit 474afa8ac1825cfa623c76adb01f3ff0464b8ae8)
---
 pkgs/by-name/ze/zenith/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenith/package.nix b/pkgs/by-name/ze/zenith/package.nix
index a0d8928478b0..fe2e34fbe294 100644
--- a/pkgs/by-name/ze/zenith/package.nix
+++ b/pkgs/by-name/ze/zenith/package.nix
@@ -7,8 +7,6 @@
   makeWrapper,
 }:
 
-assert nvidiaSupport -> stdenv.hostPlatform.isLinux;
-
 rustPlatform.buildRustPackage rec {
   pname = "zenith";
   version = "0.14.1";
@@ -45,6 +43,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/bvaisvil/zenith";
     license = licenses.mit;
     maintainers = with maintainers; [ wegank ];
-    platforms = platforms.unix;
+    platforms = if nvidiaSupport then platforms.linux else platforms.unix;
   };
 }
