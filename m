From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mydumper: 0.21.1-1 -> 1.0.1-1
Date: Tue, 10 Feb 2026 21:51:06 +0000
Message-ID: <489222.patch.52d14b80e511@nixpkgs.nixlore.dev>
In-Reply-To: <489222@nixpkgs.nixlore.dev>
References: <489222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489222/commits/52d14b80e511e181f0022739556fc071497b521c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index a90f076f3abf..8df8242fa52c 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mydumper";
-  version = "0.21.1-1";
+  version = "1.0.1-1";
 
   src = fetchFromGitHub {
     owner = "mydumper";
     repo = "mydumper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6x0d1Ywgy6kkfDs3KsS6pRK0/3z9Ur7klO8xMTsoDPI=";
+    hash = "sha256-lYm5avkqX6QLq4zj+B1LivDeQMVVQgL4OcXgX0snuA0=";
     # as of mydumper v0.16.5-1, mydumper extracted its docs into a submodule
     fetchSubmodules = true;
   };
@@ -68,16 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMYSQL_INCLUDE_DIR=${lib.getDev libmysqlclient}/include/mysql"
   ];
 
-  env.NIX_CFLAGS_COMPILE = (
-    if stdenv.hostPlatform.isDarwin then
-      toString [
-        "-Wno-error=format"
-        "-Wno-error=sometimes-uninitialized"
-      ]
-    else
-      "-Wno-error=maybe-uninitialized"
-  );
-
   postPatch = ''
     # as of mydumper v0.14.5-1, mydumper tries to install its config to /etc
     substituteInPlace CMakeLists.txt\
