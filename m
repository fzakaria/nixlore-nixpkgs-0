From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] darwin.copyfile: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:46 +0000
Message-ID: <508474.patch.44fc4a5e8b45@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/44fc4a5e8b45e321b8485608bd715c1ade55ae7d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/co/copyfile/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix b/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix
index 413e6532b3a6..f76e5beaa766 100644
--- a/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix
+++ b/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix
@@ -1,12 +1,11 @@
 {
-  lib,
-  apple-sdk,
   mkAppleDerivation,
+  sourceRelease,
   stdenvNoCC,
 }:
 
 let
-  xnu = apple-sdk.sourceRelease "xnu";
+  xnu = sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "copyfile-deps-private-headers";
