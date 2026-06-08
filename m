From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4th: fix build with structuredAttrs
Date: Mon, 08 Jun 2026 06:36:31 +0000
Message-ID: <529404.patch.f33eed8b4778@nixpkgs.nixlore.dev>
In-Reply-To: <529404@nixpkgs.nixlore.dev>
References: <529404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529404/commits/f33eed8b47780cdcec9be4f11dbb6a0ce3a640ea
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97d56b5aabd10ca41aa5c6060bcb852a62b6a3a5)
---
 pkgs/by-name/_4/_4th/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_4/_4th/package.nix b/pkgs/by-name/_4/_4th/package.nix
index 325b497f082d..7252f203a693 100644
--- a/pkgs/by-name/_4/_4th/package.nix
+++ b/pkgs/by-name/_4/_4th/package.nix
@@ -8,6 +8,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "4th";
   version = "3.64.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://sourceforge.net/projects/forth-4th/files/4th-${finalAttrs.version}/4th-${finalAttrs.version}-unix.tar.gz";
     hash = "sha256-ufQiuRDPmcYzFSQf16cuZSrOEbH3itq7yZYo87zPs1g=";
@@ -26,7 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = [
-    "-C sources"
+    "-C"
+    "sources"
     "CC:=$(CC)"
     "AR:=$(AR)"
   ];
