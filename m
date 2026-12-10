From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.swoole: 6.2.3 -> 6.3.1
Date: Thu, 10 Dec 2026 21:02:45 +0000
Message-ID: <600495.patch.991fbb98ea82@nixpkgs.nixlore.dev>
In-Reply-To: <600495@nixpkgs.nixlore.dev>
References: <600495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600495/commits/991fbb98ea828a2e0e8ab33e233a3bf70b71e439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6d53de2c603f743bd66d5dbfbb7abfa68c33e09)
---
 pkgs/development/php-packages/swoole/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index 573f99fd9e9f..3cf73d312e19 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -12,22 +12,15 @@
 
 buildPecl (finalAttrs: {
   pname = "swoole";
-  version = "6.2.3";
+  version = "6.3.1";
 
   src = fetchFromGitHub {
     owner = "swoole";
     repo = "swoole-src";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VAtFR90bnS0ipta/BSOmmcEGTB+rzIQ83hm4lmrPJVI=";
+    hash = "sha256-JJHWlnsTFmhu4FTFYSB6FeD6yAmpdxG0pBenfJpQSs0=";
   };
 
-  # sw_usleep is undefined in the non-futex (Darwin) path
-  # https://github.com/swoole/swoole-src/issues/6243
-  postPatch = ''
-    substituteInPlace src/core/misc.cc \
-      --replace-fail "sw_usleep(1000);" "usleep(1000);"
-  '';
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -45,6 +38,6 @@ buildPecl (finalAttrs: {
     homepage = "https://www.swoole.com";
     license = lib.licenses.asl20;
     teams = [ lib.teams.php ];
-    broken = lib.versionAtLeast php.version "8.5";
+    broken = lib.versionAtLeast php.version "8.6";
   };
 })
