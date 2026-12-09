From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.swoole: 6.2.3 -> 6.3.1
Date: Wed, 09 Dec 2026 12:02:51 +0000
Message-ID: <599796.patch.b6d53de2c603@nixpkgs.nixlore.dev>
In-Reply-To: <599796@nixpkgs.nixlore.dev>
References: <599796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599796/commits/b6d53de2c603f743bd66d5dbfbb7abfa68c33e09
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
